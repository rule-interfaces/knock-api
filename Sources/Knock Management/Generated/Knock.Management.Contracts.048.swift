public import Coder
public import IETF_RFC_3339
public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct AuditLogs: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var auditLogs: Knock.Management.Path.V1.AuditLogs { .init(contract: contract) }
}

extension Knock.Management.Path.V1.AuditLogs {
    public func list(
        environment: String? = nil,
        action: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.Action? = nil,
        actorId: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ActorId? = nil,
        resourceType: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.AuditLogs.Reply.List {
        try await self.contract.v1.auditLogs.list(
            KnockManagementContracts2.V1.AuditLogs.Request.ListQuery(
                environment: environment,
                action: action,
                actorId: actorId,
                resourceType: resourceType,
                since: since,
                until: until,
                after: after,
                before: before,
                limit: limit
            )
        )
    }
}
