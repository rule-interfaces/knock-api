#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Knock_Access
    import Knock_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origins`() {
            Self.record("Knock.origin(in:)", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Knock.origin(in: .eu))
                } catch {}
            }
            Self.record("Knock.Service.origin(in:)", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Knock.Service.origin(in: .eu))
                } catch {}
            }
        }

        @Test
        func `Clients`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.knock.app")
            let key: Knock.Key = "key"
            let token: Knock.Service.Token = "token"
            Self.record("Knock.client(at:key:user:branch:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Knock.client(at: origin, key: key, over: network))
                } catch {}
            }
            Self.record("Knock.Service.client(at:token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Knock.Service.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
