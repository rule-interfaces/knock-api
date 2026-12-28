public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Knock.Message]
        public var pageInfo: Knock.PageInfo

        public init(items: [Knock.Message], pageInfo: Knock.PageInfo) {
            self.items = items
            self.pageInfo = pageInfo
        }
    }
}
