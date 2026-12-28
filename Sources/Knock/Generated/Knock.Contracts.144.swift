public import Coder
public import IETF_RFC_3339
public import JSON
public import Knock_Types

extension Knock.Path.V1 {
    public struct User: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1 {
    public func user(_ userId: String) -> Knock.Path.V1.User { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User {
    public func merge(fromUserId: String) async throws(Knock.Failure) -> Knock.User {
        try await self.contract.v1.users.merge(userId: self.userId, KnockContracts.API.V1.Users.Request.Merge(fromUserId: fromUserId))
    }

    public func get() async throws(Knock.Failure) -> Knock.User { try await self.contract.v1.users.get(userId: self.userId) }

    public func identify(
        avatar: String? = nil,
        channelData: [String: KnockContracts.API.V1.Users.Request.Identify.ChannelData]? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        email: String? = nil,
        locale: String? = nil,
        name: String? = nil,
        phoneNumber: String? = nil,
        preferences: [String: Knock.PreferenceSetRequest]? = nil,
        timezone: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Knock.Failure) -> Knock.User {
        try await self.contract.v1.users.identify(
            userId: self.userId,
            KnockContracts.API.V1.Users.Request.Identify(
                avatar: avatar,
                channelData: channelData,
                createdAt: createdAt,
                email: email,
                locale: locale,
                name: name,
                phoneNumber: phoneNumber,
                preferences: preferences,
                timezone: timezone,
                additional: additional
            )
        )
    }

    public func delete() async throws(Knock.Failure) { try await self.contract.v1.users.delete(userId: self.userId) }
}
