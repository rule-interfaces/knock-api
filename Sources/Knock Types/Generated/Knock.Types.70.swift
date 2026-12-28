public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscordChannelConnection: Hashable, Sendable, JSON.Coded {
        public var channelId: String
        public var knockTenantId: String?

        public init(channelId: String, knockTenantId: String? = nil) {
            self.channelId = channelId
            self.knockTenantId = knockTenantId
        }
    }
}
