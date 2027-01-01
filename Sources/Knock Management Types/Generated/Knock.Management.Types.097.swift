public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsMessageEngagement: Hashable, Sendable, JSON.Coded {
        public var messages: Knock.Management.AnalyticsMessageEngagement.Messages

        public init(messages: Knock.Management.AnalyticsMessageEngagement.Messages) {
            self.messages = messages
        }
    }
}

extension Knock.Management.AnalyticsMessageEngagement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var archived: Int64
        public var interacted: Int64
        public var linkClicked: Int64
        public var read: Int64
        public var seen: Int64

        public init(archived: Int64, interacted: Int64, linkClicked: Int64, read: Int64, seen: Int64) {
            self.archived = archived
            self.interacted = interacted
            self.linkClicked = linkClicked
            self.read = read
            self.seen = seen
        }
    }
}
