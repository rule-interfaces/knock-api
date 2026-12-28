public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Commits {
    public struct Promote: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.Commits {
    public var promote: Knock.Management.Path.V1.Commits.Promote { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Commits.Promote {
    public func callAsFunction(
        toEnvironment: String,
        branch: String? = nil,
        resourceType: KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType? = nil,
        resourceId: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery {
        try await self.contract.v1.commits.promote(
            KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery(toEnvironment: toEnvironment, branch: branch, resourceType: resourceType, resourceId: resourceId)
        )
    }
}
