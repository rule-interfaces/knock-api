import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var pageSize: Int64
        public var after: String?
        public var before: String?

        public init(typename: String, pageSize: Int64, after: String? = nil, before: String? = nil) {
            self.typename = typename
            self.pageSize = pageSize
            self.after = after
            self.before = before
        }
    }
}
