public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelAnalytics: Hashable, Sendable, JSON.Coded {
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var engagement: Knock.Management.AnalyticsMessageEngagement
        public var messages: Knock.Management.AnalyticsMessageCounts
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            engagement: Knock.Management.AnalyticsMessageEngagement,
            messages: Knock.Management.AnalyticsMessageCounts,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.endingAt = endingAt
            self.engagement = engagement
            self.messages = messages
            self.startingAt = startingAt
        }
    }
}
