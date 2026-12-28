#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Email
    import Knock_Management
    import Testing

    extension Allocations {
        @Test
        func `A claim of a headless account`() {
            let email = Coder.Text<Email::Email.Address>("ian@example.com", read: { (_: String) throws(CancellationError) -> Email::Email.Address in throw CancellationError() })
            let api = Knock.Management.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: nil) })
            let claim = Knock.Management.Path(api).v1.headlessAccounts.claim
            Self.record("Knock.Management.Path.V1.HeadlessAccounts.Claim.callAsFunction(email:)", expected: 16) { () async in
                do throws(Knock.Management.Failure) {
                    Benchmark.consume(try await claim(email: email))
                } catch {}
            }
        }
    }
#endif
