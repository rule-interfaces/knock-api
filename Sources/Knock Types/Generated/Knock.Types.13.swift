import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInAppFeedResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.InAppFeedItem]
        public var meta: Knock.UserInAppFeedResponse.Meta
        public var pageInfo: Knock.PageInfo
        public var vars: JSON

        public init(entries: [Knock.InAppFeedItem], meta: Knock.UserInAppFeedResponse.Meta, pageInfo: Knock.PageInfo, vars: JSON) {
            self.entries = entries
            self.meta = meta
            self.pageInfo = pageInfo
            self.vars = vars
        }
    }
}

extension Knock.UserInAppFeedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var totalCount: Int64
        public var unreadCount: Int64
        public var unseenCount: Int64

        public init(typename: String, totalCount: Int64, unreadCount: Int64, unseenCount: Int64) {
            self.typename = typename
            self.totalCount = totalCount
            self.unreadCount = unreadCount
            self.unseenCount = unseenCount
        }
    }
}
