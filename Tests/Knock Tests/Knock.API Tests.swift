import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Knock
import Knock_Management
import Knock_Test_Support
import Synchronization
import Testing

@Suite struct `Knock.API Tests` {}

extension `Knock.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func sorted(_ text: Swift.String) throws -> Swift.String {
        try JSON.parse(text).serialize(keys: .sorted)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Knock.Path {
        Knock.Path(
            Knock.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of a user is read and written`() throws {
        let example =
            #"{"__typename":"User","email":"ian.malcolm@chaos.theory","id":"user_id","name":"Dr. Ian Malcolm","updated_at":"2024-05-22T12:00:00Z"}"#
        let user = try Knock.User.coder.parse(json: Self.json(example))

        #expect(user.id == "user_id")
        #expect(try Knock.User.coder.json(user).serialize(keys: .sorted) == Self.sorted(example))
    }

    @Test
    func `a triggered workflow is one whole request, with its idempotency key`() async throws {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let asked = Mutex<[HTTP.Router.Request]>([])
        let api = Knock.API(sending: { request in
            asked.withLock { $0.append(request) }
            return HTTP.Router.Response(
                status: .ok,
                headers: [],
                content: #"{"workflow_run_id":"05f6ed0c-0d1d-4d1f-9bd8-3c2f9f1c2d3e"}"#.utf8.map(Byte.init(bitPattern:))
            )
        })

        let reply = try await Knock.Path(api).v1.workflow("dinosaurs-loose").trigger(
            .init(idempotencyKey: "order-1"),
            .init(recipients: [.text("dr_grant")])
        )

        let request = try #require(asked.withLock { $0.first })
        #expect(reply.workflowRunId.text == "05f6ed0c-0d1d-4d1f-9bd8-3c2f9f1c2d3e")
        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/workflows/dinosaurs-loose/trigger")
        #expect(request.headers[.init(unchecked: "Idempotency-Key")].map(\.text) == ["order-1"])
        #expect(request.headers[.contentType].map(\.text) == ["application/json"])
        #expect(try Self.sorted(Self.text(request.content)) == #"{"recipients":["dr_grant"]}"#)
    }

    @Test
    func `a refusal of the API gives Knock's code and words`() async {
        let knock = Self.answering(
            .forbidden,
            #"{"code":"authorization","message":"Access token not set.","status":403,"type":"authentication_error"}"#
        )

        await #expect(throws: Knock.Failure.refused(.forbidden, code: "authorization", reason: "Access token not set.", problems: [])) {
            _ = try await knock.v1.user("dr_grant").get()
        }
    }

    @Test
    func `a refusal of the management API gives each problem`() async {
        let body =
            #"{"code":"invalid_params","errors":[{"field":"workflow.name","message":"can't be blank","type":"required"},"not allowed"],"message":"One or more parameters supplied were invalid","status":422,"type":"invalid_request_error"}"#
        let knock = Knock.Management.Path(
            Knock.Management.API(sending: { _ in
                HTTP.Router.Response(status: .unprocessableContent, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
        let expected = Knock.Failure.refused(
            .unprocessableContent,
            code: "invalid_params",
            reason: "One or more parameters supplied were invalid",
            problems: [
                .init(field: "workflow.name", message: "can't be blank", type: "required"),
                .init(message: "not allowed"),
            ]
        )

        await #expect(throws: expected) {
            _ = try await knock.v1.whoami.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Knock.Failure.refused(
            .badRequest,
            code: "invalid_params",
            reason: "no name",
            problems: [.init(field: "name", message: "missing"), .init(message: "not allowed")]
        )
        var response = HTTP.Router.Response(status: .ok)
        try Knock.Failure.refusal.serialize(failure, into: &response)

        #expect(try Knock.Failure.refusal.parse(&response) == failure)
    }
}
