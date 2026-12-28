public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct ChannelGroups: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var channelGroups: Knock.Management.Path.V1.ChannelGroups { .init(contract: contract) }
}

extension Knock.Management.Path.V1.ChannelGroups {
    public func list(after: String? = nil, before: String? = nil, limit: Int64? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ChannelGroups.Reply.List {
        try await self.contract.v1.channelGroups.list(KnockManagementContracts2.V1.ChannelGroups.Request.ListQuery(after: after, before: before, limit: limit))
    }
}
