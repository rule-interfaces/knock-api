import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct ChannelProviders: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var channelProviders: Knock.Management.Path.V1.ChannelProviders { .init(contract: contract) }
}

extension Knock.Management.Path.V1.ChannelProviders {
    public func list() async throws(Knock.Management.Failure) -> Knock.Management.ChannelProvidersResponse { try await self.contract.v1.channelProviders.list() }
}
