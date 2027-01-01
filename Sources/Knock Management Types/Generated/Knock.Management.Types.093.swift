public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct MessageAnalytics: Hashable, Sendable, JSON.Coded {
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var series: [Knock.Management.MessageAnalytics.Series]
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timezone: String
        public var total: Int64
        public var totalsBy: Knock.Management.MessageAnalyticsBreakdown
        public var uniqueRecipients: Int64?

        public init(
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            series: [Knock.Management.MessageAnalytics.Series],
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timezone: String,
            total: Int64,
            totalsBy: Knock.Management.MessageAnalyticsBreakdown,
            uniqueRecipients: Int64? = nil
        ) {
            self.endingAt = endingAt
            self.series = series
            self.startingAt = startingAt
            self.timezone = timezone
            self.total = total
            self.totalsBy = totalsBy
            self.uniqueRecipients = uniqueRecipients
        }
    }
}

extension Knock.Management.MessageAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var groupedBy: Knock.Management.MessageAnalyticsBreakdown

        public init(count: Int64, date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, groupedBy: Knock.Management.MessageAnalyticsBreakdown) {
            self.count = count
            self.date = date
            self.groupedBy = groupedBy
        }
    }
}
