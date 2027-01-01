import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Tags: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var tags: Knock.Management.Path.V1.Tags { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Tags {
    public func list() async throws(Knock.Management.Failure) -> Knock.Management.TagsResponse { try await self.contract.v1.tags.list() }
}
