public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1.Hostname {
    public struct Verify: Sendable {
        package let contract: KnockManagementContracts.API
        package let hostname: String
    }
}

extension Knock.Management.Path.V1.Hostname {
    public var verify: Knock.Management.Path.V1.Hostname.Verify { .init(contract: contract, hostname: hostname) }
}

extension Knock.Management.Path.V1.Hostname.Verify {
    public func replace() async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Domains.Verify.Reply.Replace {
        try await self.contract.v1.domains.verify.replace(hostname: self.hostname)
    }
}
