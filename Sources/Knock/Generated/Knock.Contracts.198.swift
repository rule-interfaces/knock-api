public import Knock_Types

extension Knock.Path.V1 {
    public struct Message: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1 {
    public func message(_ messageId: String) -> Knock.Path.V1.Message { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message {
    public func get() async throws(Knock.Failure) -> Knock.Message { try await self.contract.v1.messages.get(messageId: self.messageId) }
}
