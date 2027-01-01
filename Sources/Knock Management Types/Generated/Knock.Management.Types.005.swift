public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        public var pageSize: Int64
        public var after: String?
        public var before: String?

        public init(pageSize: Int64, after: String? = nil, before: String? = nil) {
            self.pageSize = pageSize
            self.after = after
            self.before = before
        }
    }
}
