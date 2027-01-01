public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct WorkflowAnalytics: Hashable, Sendable, JSON.Coded {
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var interval: Knock.Management.WorkflowAnalytics.Interval
        public var series: [Knock.Management.WorkflowAnalytics.Series]
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var steps: [Knock.Management.WorkflowAnalytics.Steps]
        public var timezone: String
        public var topLinks: [Knock.Management.AnalyticsTopLink]
        public var totals: Knock.Management.WorkflowAnalytics.Totals
        public var goal: Knock.Management.WorkflowAnalytics.Goal?

        public init(
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            interval: Knock.Management.WorkflowAnalytics.Interval,
            series: [Knock.Management.WorkflowAnalytics.Series],
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            steps: [Knock.Management.WorkflowAnalytics.Steps],
            timezone: String,
            topLinks: [Knock.Management.AnalyticsTopLink],
            totals: Knock.Management.WorkflowAnalytics.Totals,
            goal: Knock.Management.WorkflowAnalytics.Goal? = nil
        ) {
            self.endingAt = endingAt
            self.interval = interval
            self.series = series
            self.startingAt = startingAt
            self.steps = steps
            self.timezone = timezone
            self.topLinks = topLinks
            self.totals = totals
            self.goal = goal
        }
    }
}

extension Knock.Management.WorkflowAnalytics.Goal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var attributedCompletions: Int64
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(attributedCompletions: Int64, endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.attributedCompletions = attributedCompletions
            self.endingAt = endingAt
            self.startingAt = startingAt
        }
    }
}

extension Knock.Management.WorkflowAnalytics.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "hour": .hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .hour: "hour"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowAnalytics.Series {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var delivered: Int64
        public var sent: Int64

        public init(delivered: Int64, sent: Int64) {
            self.delivered = delivered
            self.sent = sent
        }
    }
}

extension Knock.Management.WorkflowAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Goal: Hashable, Sendable, JSON.Coded {
        public var attributedCompletions: Int64
        public var attributionWindowDays: Int64
        public var goalKey: String
        public var series: [Knock.Management.WorkflowAnalytics.Goal.Series]

        public init(attributedCompletions: Int64, attributionWindowDays: Int64, goalKey: String, series: [Knock.Management.WorkflowAnalytics.Goal.Series]) {
            self.attributedCompletions = attributedCompletions
            self.attributionWindowDays = attributionWindowDays
            self.goalKey = goalKey
            self.series = series
        }
    }
}

extension Knock.Management.WorkflowAnalytics {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case hour
        case other(String)
    }
}

extension Knock.Management.WorkflowAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var engagement: Knock.Management.AnalyticsEngagement
        public var messages: Knock.Management.WorkflowAnalytics.Series.Messages
        public var runs: Knock.Management.WorkflowRunCounts
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            engagement: Knock.Management.AnalyticsEngagement,
            messages: Knock.Management.WorkflowAnalytics.Series.Messages,
            runs: Knock.Management.WorkflowRunCounts,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.endingAt = endingAt
            self.engagement = engagement
            self.messages = messages
            self.runs = runs
            self.startingAt = startingAt
        }
    }
}

extension Knock.Management.WorkflowAnalytics {
    @Coded(keys: .snake)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var engagement: Knock.Management.AnalyticsEngagement
        public var messages: Knock.Management.AnalyticsMessageCounts
        public var removed: Bool
        public var runs: Knock.Management.WorkflowStepRunCounts
        public var stepRef: String?

        public init(
            engagement: Knock.Management.AnalyticsEngagement,
            messages: Knock.Management.AnalyticsMessageCounts,
            removed: Bool,
            runs: Knock.Management.WorkflowStepRunCounts,
            stepRef: String? = nil
        ) {
            self.engagement = engagement
            self.messages = messages
            self.removed = removed
            self.runs = runs
            self.stepRef = stepRef
        }
    }
}

extension Knock.Management.WorkflowAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var engagement: Knock.Management.AnalyticsEngagement
        public var messages: Knock.Management.AnalyticsMessageCounts
        public var runs: Knock.Management.WorkflowRunCounts

        public init(engagement: Knock.Management.AnalyticsEngagement, messages: Knock.Management.AnalyticsMessageCounts, runs: Knock.Management.WorkflowRunCounts) {
            self.engagement = engagement
            self.messages = messages
            self.runs = runs
        }
    }
}
