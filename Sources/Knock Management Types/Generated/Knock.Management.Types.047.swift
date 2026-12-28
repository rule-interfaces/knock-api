public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppFeedTemplate: Hashable, Sendable, JSON.Coded {
        public var markdownBody: String
        public var actionButtons: [Knock.Management.InAppFeedTemplate.ActionButtons]?
        public var actionUrl: String?

        public init(markdownBody: String, actionButtons: [Knock.Management.InAppFeedTemplate.ActionButtons]? = nil, actionUrl: String? = nil) {
            self.markdownBody = markdownBody
            self.actionButtons = actionButtons
            self.actionUrl = actionUrl
        }
    }
}

extension Knock.Management.InAppFeedTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionButtons: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var label: String

        public init(action: String, label: String) {
            self.action = action
            self.label = label
        }
    }
}
