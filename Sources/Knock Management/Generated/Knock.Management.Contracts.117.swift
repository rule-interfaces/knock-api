public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Tag: Sendable {
        package let contract: KnockManagementContracts.API
        package let name: String
    }
}

extension Knock.Management.Path.V1 {
    public func tag(_ name: String) -> Knock.Management.Path.V1.Tag { .init(contract: contract, name: name) }
}

extension Knock.Management.Path.V1.Tag {
    public func upsert(tag: Knock.Management.TagRequest) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Tags.Reply.Upsert {
        try await self.contract.v1.tags.upsert(name: self.name, KnockManagementContracts2.V1.Tags.Request.Upsert(tag: tag))
    }

    public func delete() async throws(Knock.Management.Failure) { try await self.contract.v1.tags.delete(name: self.name) }
}
