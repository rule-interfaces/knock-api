#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Email
    import Knock_Management
    import Testing

    extension Allocations {
        @Test
        func `A request with an address and a list of members`() {
            let email = Coder.Text<Email::Email.Address>("ian@example.com", read: { (_: String) throws(CancellationError) -> Email::Email.Address in throw CancellationError() })
            Self.record("KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues.CallAsFunction.init(email:)", expected: 0) {
                Benchmark.consume(KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues.CallAsFunction(email: email))
            }
            let page = Knock.Management.PageInfo(pageSize: 50)
            Self.record("KnockManagementContracts2.V1.Members.Reply.List.init(entries:pageInfo:)", expected: 0) {
                Benchmark.consume(KnockManagementContracts2.V1.Members.Reply.List(entries: [], pageInfo: page))
            }
        }
    }
#endif
