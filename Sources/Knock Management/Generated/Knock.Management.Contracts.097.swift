public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct MessageType: Sendable {
        package let contract: KnockManagementContracts.API
        package let messageTypeKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func messageType(_ messageTypeKey: String) -> Knock.Management.Path.V1.MessageType { .init(contract: contract, messageTypeKey: messageTypeKey) }
}

extension Knock.Management.Path.V1.MessageType {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.MessageType {
        try await self.contract.v1.messageTypes.get(
            messageTypeKey: self.messageTypeKey,
            KnockManagementContracts1.V1.MessageTypes.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        messageType: Knock.Management.MessageTypeRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        preserveSemver: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Reply.Upsert {
        try await self.contract.v1.messageTypes.upsert(
            messageTypeKey: self.messageTypeKey,
            KnockManagementContracts1.V1.MessageTypes.Request.UpsertQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                force: force,
                preserveSemver: preserveSemver,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts1.V1.MessageTypes.Request.Upsert(messageType: messageType)
        )
    }

    public func delete(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Reply.Delete {
        try await self.contract.v1.messageTypes.delete(messageTypeKey: self.messageTypeKey, KnockManagementContracts1.V1.MessageTypes.Request.DeleteQuery(environment: environment))
    }
}
