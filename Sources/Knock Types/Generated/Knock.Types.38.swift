public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListObjectsResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Object]
        public var pageInfo: Knock.PageInfo

        public init(entries: [Knock.Object], pageInfo: Knock.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
