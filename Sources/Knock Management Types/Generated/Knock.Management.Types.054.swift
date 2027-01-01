public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideAnalytics: Hashable, Sendable, JSON.Coded {
        public var audienceCount: Int64
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var engagement: Knock.Management.GuideAnalytics.Engagement
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            audienceCount: Int64,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            engagement: Knock.Management.GuideAnalytics.Engagement,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.audienceCount = audienceCount
            self.endingAt = endingAt
            self.engagement = engagement
            self.startingAt = startingAt
        }
    }
}

extension Knock.Management.GuideAnalytics.Engagement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var archived: Int64
        public var interacted: Int64
        public var seen: Int64

        public init(archived: Int64, interacted: Int64, seen: Int64) {
            self.archived = archived
            self.interacted = interacted
            self.seen = seen
        }
    }
}

extension Knock.Management.GuideAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Engagement: Hashable, Sendable, JSON.Coded {
        public var messages: Knock.Management.GuideAnalytics.Engagement.Messages

        public init(messages: Knock.Management.GuideAnalytics.Engagement.Messages) {
            self.messages = messages
        }
    }
}
