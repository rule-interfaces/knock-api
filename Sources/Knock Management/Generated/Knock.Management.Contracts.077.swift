public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct GuideGroup: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideGroupKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func guideGroup(_ guideGroupKey: String) -> Knock.Management.Path.V1.GuideGroup { .init(contract: contract, guideGroupKey: guideGroupKey) }
}

extension Knock.Management.Path.V1.GuideGroup {
    public func get(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.GuideGroup {
        try await self.contract.v1.guideGroups.get(guideGroupKey: self.guideGroupKey, KnockManagementContracts1.V1.GuideGroups.Request.GetQuery(environment: environment, branch: branch))
    }

    public func update(
        _ query: KnockManagementContracts1.V1.GuideGroups.Request.UpdateQuery,
        _ request: KnockManagementContracts1.V1.GuideGroups.Request.Update
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.GuideGroups.Reply.Update {
        try await self.contract.v1.guideGroups.update(guideGroupKey: self.guideGroupKey, query, request)
    }
}
