#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Knock
    import Knock_HTTP_Client
    import Knock_Management
    import Synchronization
    import Testing

    @Suite struct `Knock Tests` {}

    extension `Knock Tests` {
        @Test
        func `the client sends the key, the user token and the branch to the region's host`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .noContent, headers: [], content: nil)
            }
            let client = try Knock.client(at: Knock.origin(in: .eu), key: "pk_1", user: "jwt", branch: "new", over: network)
            try await Knock.Path(Knock.API(over: client)).v1.user("dr_grant").delete()
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .delete)
            #expect(request.target.reference == "https://api.eu.knock.app/v1/users/dr_grant")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer pk_1"])
            #expect(request.headers[Knock.Token.field].map(\.text) == ["jwt"])
            #expect(request.headers[Knock.Branch.field].map(\.text) == ["new"])
        }

        @Test
        func `the client sends a service token to the management API`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .noContent, headers: [], content: nil)
            }
            let client = try Knock.Service.client(at: Knock.Service.origin(), token: "knock_st_1", over: network)
            _ = try await Knock.Management.Path(Knock.Management.API(over: client)).v1.tag("billing").delete()
            let request = try #require(asked.withLock { $0.first })

            #expect(request.target.reference == "https://control.knock.app/v1/tags/billing")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer knock_st_1"])
            #expect(request.headers[Knock.Token.field].isEmpty)
        }

        @Test
        func `a region has its API and its management API at their own hosts`() throws {
            #expect(try Knock.origin() == IETF.RFC.`3986`.URI("https://api.knock.app"))
            #expect(try Knock.Service.origin(in: .eu) == IETF.RFC.`3986`.URI("https://control.eu.knock.app"))
        }
    }
#endif
