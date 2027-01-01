public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsEngagement: Hashable, Sendable, JSON.Coded {
        public var events: Knock.Management.AnalyticsEngagement.Events
        public var uniqueRecipients: Knock.Management.AnalyticsEngagement.UniqueRecipients

        public init(events: Knock.Management.AnalyticsEngagement.Events, uniqueRecipients: Knock.Management.AnalyticsEngagement.UniqueRecipients) {
            self.events = events
            self.uniqueRecipients = uniqueRecipients
        }
    }
}

extension Knock.Management.AnalyticsEngagement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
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

extension Knock.Management.AnalyticsEngagement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UniqueRecipients: Hashable, Sendable, JSON.Coded {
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
