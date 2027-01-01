public import JSON
public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Hostname: Sendable {
        package let contract: KnockManagementContracts.API
        package let hostname: String
    }
}

extension Knock.Management.Path.V1 {
    public func hostname(_ hostname: String) -> Knock.Management.Path.V1.Hostname { .init(contract: contract, hostname: hostname) }
}

extension Knock.Management.Path.V1.Hostname {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Domain { try await self.contract.v1.domains.get(hostname: self.hostname) }

    public func replace(domain: Knock.Management.DomainRequest) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Domains.Reply.Replace {
        try await self.contract.v1.domains.replace(hostname: self.hostname, KnockManagementContracts2.V1.Domains.Request.Replace(domain: domain))
    }

    public func delete() async throws(Knock.Management.Failure) -> JSON { try await self.contract.v1.domains.delete(hostname: self.hostname) }
}
