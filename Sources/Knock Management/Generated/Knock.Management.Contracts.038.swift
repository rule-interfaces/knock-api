public import Coder
public import IETF_RFC_9562
public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Channels: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var channels: Knock.Management.Path.V1.Channels { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Channels {
    public func list(
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        include: [String]? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Channels.Reply.List {
        try await self.contract.v1.channels.list(KnockManagementContracts2.V1.Channels.Request.ListQuery(id: id, include: include, after: after, before: before, limit: limit))
    }
}
