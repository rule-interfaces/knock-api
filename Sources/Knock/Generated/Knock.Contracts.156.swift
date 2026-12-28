public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.User.Guides {
    public struct Item: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.User.Guides {
    public func callAsFunction(_ channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Path.V1.User.Guides.Item { .init(contract: contract, userId: userId, channelId: channelId) }
}

extension Knock.Path.V1.User.Guides.Item {
    public func list(tenant: String? = nil, data: String? = nil, type: String? = nil) async throws(Knock.Failure) -> Knock.GuidesResponse {
        try await self.contract.v1.users.guides.list(userId: self.userId, channelId: self.channelId, KnockContracts.API.V1.Users.Guides.Request.ListQuery(tenant: tenant, data: data, type: type))
    }
}
