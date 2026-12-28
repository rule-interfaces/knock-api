public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTenantsResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Tenant]
        public var pageInfo: Knock.PageInfo

        public init(entries: [Knock.Tenant], pageInfo: Knock.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
