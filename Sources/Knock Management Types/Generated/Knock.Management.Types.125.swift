public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsTopLink: Hashable, Sendable, JSON.Coded {
        public var clickEvents: Int64
        public var series: [Knock.Management.AnalyticsTopLink.Series]
        public var stepRef: String
        public var uniqueClickers: Int64
        public var url: String

        public init(clickEvents: Int64, series: [Knock.Management.AnalyticsTopLink.Series], stepRef: String, uniqueClickers: Int64, url: String) {
            self.clickEvents = clickEvents
            self.series = series
            self.stepRef = stepRef
            self.uniqueClickers = uniqueClickers
            self.url = url
        }
    }
}

extension Knock.Management.AnalyticsTopLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var clickEvents: Int64
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uniqueClickers: Int64

        public init(clickEvents: Int64, endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uniqueClickers: Int64) {
            self.clickEvents = clickEvents
            self.endingAt = endingAt
            self.startingAt = startingAt
            self.uniqueClickers = uniqueClickers
        }
    }
}
