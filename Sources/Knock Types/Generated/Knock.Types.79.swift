import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageChatContent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var connection: JSON
        public var template: Knock.MessageChatContent.Template
        public var metadata: JSON?

        public init(typename: String, connection: JSON, template: Knock.MessageChatContent.Template, metadata: JSON? = nil) {
            self.typename = typename
            self.connection = connection
            self.template = template
            self.metadata = metadata
        }
    }
}

extension Knock.MessageChatContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var blocks: [Knock.Block]?
        public var jsonContent: JSON?
        public var summary: String?

        public init(blocks: [Knock.Block]? = nil, jsonContent: JSON? = nil, summary: String? = nil) {
            self.blocks = blocks
            self.jsonContent = jsonContent
            self.summary = summary
        }
    }
}
