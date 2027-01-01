import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct ChannelProvider: Sendable {
        package let contract: KnockManagementContracts.API
        package let providerId: String
    }
}

extension Knock.Management.Path.V1 {
    public func channelProvider(_ providerId: String) -> Knock.Management.Path.V1.ChannelProvider { .init(contract: contract, providerId: providerId) }
}

extension Knock.Management.Path.V1.ChannelProvider {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.ChannelProvider { try await self.contract.v1.channelProviders.get(providerId: self.providerId) }
}
