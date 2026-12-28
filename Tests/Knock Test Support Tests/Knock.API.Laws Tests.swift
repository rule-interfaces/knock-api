import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Knock
import Knock_Management
import Knock_Test_Support
import Testing

@Suite struct `Knock.API.Laws Tests` {}

extension `Knock.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Knock.API.Call = .v1(.users(.delete(.init(userId: "dr_grant"))))
        let api = Knock.API(sending: { request in
            guard request.target.reference == "/v1/users/dr_grant" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .noContent, headers: [], content: nil)
        })

        #expect(try Knock.API.router.request(for: call).target.reference == "/v1/users/dr_grant")
        #expect(try Knock.API.Laws.reads(call))
        try await Knock.Path(api).v1.user("dr_grant").delete()
    }

    @Test
    func `a call of the management API is read back`() throws {
        let call: Knock.Management.API.Call = .v1(.tags(.delete(.init(name: "billing"))))

        #expect(try Knock.Management.API.router.request(for: call).target.reference == "/v1/tags/billing")
        #expect(try Knock.Management.API.Laws.reads(call))
    }
}
