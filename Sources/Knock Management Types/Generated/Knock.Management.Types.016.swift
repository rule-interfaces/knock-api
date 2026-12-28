public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceEventsResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.SourceEvent]

        public init(entries: [Knock.Management.SourceEvent]) {
            self.entries = entries
        }
    }
}

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceLogsResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.SourceLog]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.SourceLog], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
