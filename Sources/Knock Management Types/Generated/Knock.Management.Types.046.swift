public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatTemplate: Hashable, Sendable, JSON.Coded {
        public var jsonBody: String?
        public var markdownBody: String?
        public var settings: Knock.Management.ChatTemplate.Settings?
        public var summary: String?

        public init(jsonBody: String? = nil, markdownBody: String? = nil, settings: Knock.Management.ChatTemplate.Settings? = nil, summary: String? = nil) {
            self.jsonBody = jsonBody
            self.markdownBody = markdownBody
            self.settings = settings
            self.summary = summary
        }
    }
}

extension Knock.Management.ChatTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var recipientConnection: String?

        public init(recipientConnection: String? = nil) {
            self.recipientConnection = recipientConnection
        }
    }
}
