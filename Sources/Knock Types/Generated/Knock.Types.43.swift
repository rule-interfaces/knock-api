public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessageDeliveryLogsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Knock.MessageDeliveryLog]
        public var pageInfo: Knock.PageInfo

        public init(items: [Knock.MessageDeliveryLog], pageInfo: Knock.PageInfo) {
            self.items = items
            self.pageInfo = pageInfo
        }
    }
}
