public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourcesResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.SourcesResponse.Entries]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.SourcesResponse.Entries], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension Knock.Management.SourcesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var customImageUrl: String?
        public var description: String?
        public var environmentSettings: [String: Knock.Management.SourceEnvironmentSettings]?

        public init(key: String, name: String, customImageUrl: String? = nil, description: String? = nil, environmentSettings: [String: Knock.Management.SourceEnvironmentSettings]? = nil) {
            self.key = key
            self.name = name
            self.customImageUrl = customImageUrl
            self.description = description
            self.environmentSettings = environmentSettings
        }
    }
}
