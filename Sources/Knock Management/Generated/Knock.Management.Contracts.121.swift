import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Channel: Sendable {
        package let contract: KnockManagementContracts.API
        package let channelKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func channel(_ channelKey: String) -> Knock.Management.Path.V1.Channel { .init(contract: contract, channelKey: channelKey) }
}

extension Knock.Management.Path.V1.Channel {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Channel { try await self.contract.v1.channels.get(channelKey: self.channelKey) }
}
