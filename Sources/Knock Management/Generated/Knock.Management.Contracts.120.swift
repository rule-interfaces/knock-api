public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct ChannelGroup: Sendable {
        package let contract: KnockManagementContracts.API
        package let channelGroupKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func channelGroup(_ channelGroupKey: String) -> Knock.Management.Path.V1.ChannelGroup { .init(contract: contract, channelGroupKey: channelGroupKey) }
}

extension Knock.Management.Path.V1.ChannelGroup {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.ChannelGroup { try await self.contract.v1.channelGroups.get(channelGroupKey: self.channelGroupKey) }

    public func upsert(channelGroup: Knock.Management.ChannelGroupRequest) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ChannelGroups.Reply.Upsert {
        try await self.contract.v1.channelGroups.upsert(channelGroupKey: self.channelGroupKey, KnockManagementContracts2.V1.ChannelGroups.Request.Upsert(channelGroup: channelGroup))
    }

    public func delete() async throws(Knock.Management.Failure) { try await self.contract.v1.channelGroups.delete(channelGroupKey: self.channelGroupKey) }
}
