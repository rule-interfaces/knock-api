public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.User.Feed {
    public struct Settings: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.User.Feed {
    public var settings: Knock.Path.V1.User.Feed.Settings { .init(contract: contract, userId: userId, id: id) }
}

extension Knock.Path.V1.User.Feed.Settings {
    public func get() async throws(Knock.Failure) -> Knock.UserInAppFeedSettingsResponse { try await self.contract.v1.users.feeds.settings.get(userId: self.userId, id: self.id) }
}
