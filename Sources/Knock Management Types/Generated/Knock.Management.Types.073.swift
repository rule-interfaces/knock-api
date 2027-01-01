public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagsResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Tag]

        public init(entries: [Knock.Management.Tag]) {
            self.entries = entries
        }
    }
}

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSchemaRequest: Hashable, Sendable, JSON.Coded {
        public var properties: [Knock.Management.ItemSchemaProperty]

        public init(properties: [Knock.Management.ItemSchemaProperty]) {
            self.properties = properties
        }
    }
}
