public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Commits: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var commits: Knock.Management.Path.V1.Commits { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Commits {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        promoted: Bool? = nil,
        resourceType: KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType? = nil,
        resourceId: String? = nil,
        promoteGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        promotedFromEnvironment: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Reply.List {
        try await self.contract.v1.commits.list(
            KnockManagementContracts1.V1.Commits.Request.ListQuery(
                environment: environment,
                branch: branch,
                promoted: promoted,
                resourceType: resourceType,
                resourceId: resourceId,
                promoteGroupId: promoteGroupId,
                promotedFromEnvironment: promotedFromEnvironment,
                since: since,
                until: until,
                after: after,
                before: before,
                limit: limit
            )
        )
    }

    public func commit(
        environment: String? = nil,
        branch: String? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil,
        resourceType: KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType? = nil,
        resourceId: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Reply.Commit {
        try await self.contract.v1.commits.commit(
            KnockManagementContracts1.V1.Commits.Request.CommitQuery(
                environment: environment,
                branch: branch,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty,
                resourceType: resourceType,
                resourceId: resourceId
            )
        )
    }
}
