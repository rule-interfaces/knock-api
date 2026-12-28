public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActivitiesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Knock.Activity]
        public var pageInfo: Knock.PageInfo

        public init(items: [Knock.Activity], pageInfo: Knock.PageInfo) {
            self.items = items
            self.pageInfo = pageInfo
        }
    }
}
