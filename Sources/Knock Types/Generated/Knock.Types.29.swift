public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUsersResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.User]?
        public var pageInfo: Knock.PageInfo?

        public init(entries: [Knock.User]? = nil, pageInfo: Knock.PageInfo? = nil) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
