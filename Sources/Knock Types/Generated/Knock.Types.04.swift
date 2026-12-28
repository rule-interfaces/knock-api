public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Subscription]
        public var pageInfo: Knock.PageInfo

        public init(entries: [Knock.Subscription], pageInfo: Knock.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
