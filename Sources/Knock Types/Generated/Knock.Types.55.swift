import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAudienceMembersResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.AudienceMember]
        public var pageInfo: Knock.ListAudienceMembersResponse.PageInfo

        public init(entries: [Knock.AudienceMember], pageInfo: Knock.ListAudienceMembersResponse.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension Knock.ListAudienceMembersResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var pageSize: Int64
        public var limit: Int64
        public var after: String?
        public var before: String?
        public var totalCount: Int64?

        public init(typename: String, pageSize: Int64, limit: Int64, after: String? = nil, before: String? = nil, totalCount: Int64? = nil) {
            self.typename = typename
            self.pageSize = pageSize
            self.limit = limit
            self.after = after
            self.before = before
            self.totalCount = totalCount
        }
    }
}
