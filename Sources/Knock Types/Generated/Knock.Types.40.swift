public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessageEventsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Knock.MessageEvent]
        public var pageInfo: Knock.PageInfo

        public init(items: [Knock.MessageEvent], pageInfo: Knock.PageInfo) {
            self.items = items
            self.pageInfo = pageInfo
        }
    }
}
