public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct Broadcast: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func broadcast(_ broadcastKey: String) -> Knock.Management.Path.V1.Broadcast { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.Broadcast {
        try await self.contract.v1.broadcasts.get(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        broadcast: Knock.Management.BroadcastRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Reply.Upsert {
        try await self.contract.v1.broadcasts.upsert(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Request.UpsertQuery(environment: environment, branch: branch, annotate: annotate),
            KnockManagementContracts1.V1.Broadcasts.Request.Upsert(broadcast: broadcast)
        )
    }

    public func archive(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Reply.Archive {
        try await self.contract.v1.broadcasts.archive(broadcastKey: self.broadcastKey, KnockManagementContracts1.V1.Broadcasts.Request.ArchiveQuery(environment: environment, branch: branch))
    }
}
