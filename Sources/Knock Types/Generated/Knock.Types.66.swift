public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackTokenConnection: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var channelId: String?
        public var channelName: String?
        public var knockTenantId: String?
        public var userId: String?

        public init(accessToken: String? = nil, channelId: String? = nil, channelName: String? = nil, knockTenantId: String? = nil, userId: String? = nil) {
            self.accessToken = accessToken
            self.channelId = channelId
            self.channelName = channelName
            self.knockTenantId = knockTenantId
            self.userId = userId
        }
    }
}
