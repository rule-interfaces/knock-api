public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSchedulesResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Schedule]
        public var pageInfo: Knock.PageInfo

        public init(entries: [Knock.Schedule], pageInfo: Knock.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
