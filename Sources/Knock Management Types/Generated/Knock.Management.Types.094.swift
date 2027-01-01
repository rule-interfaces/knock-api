public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceProvidersResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.SourceProvidersResponse.Entries]

        public init(entries: [Knock.Management.SourceProvidersResponse.Entries]) {
            self.entries = entries
        }
    }
}

extension Knock.Management.SourceProvidersResponse.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}

extension Knock.Management.SourceProvidersResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var provider: Knock.Management.SourceProvidersResponse.Entries.Provider
        public var version: String

        public init(key: String, provider: Knock.Management.SourceProvidersResponse.Entries.Provider, version: String) {
            self.key = key
            self.provider = provider
            self.version = version
        }
    }
}
