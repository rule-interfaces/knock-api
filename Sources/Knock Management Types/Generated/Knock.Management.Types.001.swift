public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BroadcastAnalytics: Hashable, Sendable, JSON.Coded {
        public var engagement: Knock.Management.AnalyticsMessageEngagement
        public var messages: Knock.Management.AnalyticsMessageCounts
        public var runs: Knock.Management.BroadcastAnalytics.Runs
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uniqueRecipients: Int64

        public init(
            engagement: Knock.Management.AnalyticsMessageEngagement,
            messages: Knock.Management.AnalyticsMessageCounts,
            runs: Knock.Management.BroadcastAnalytics.Runs,
            sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uniqueRecipients: Int64
        ) {
            self.engagement = engagement
            self.messages = messages
            self.runs = runs
            self.sentAt = sentAt
            self.uniqueRecipients = uniqueRecipients
        }
    }
}

extension Knock.Management.BroadcastAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runs: Hashable, Sendable, JSON.Coded {
        public var triggered: Int64

        public init(triggered: Int64) {
            self.triggered = triggered
        }
    }
}
