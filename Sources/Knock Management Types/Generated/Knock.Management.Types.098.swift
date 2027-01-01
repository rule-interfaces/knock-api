public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsMessageCounts: Hashable, Sendable, JSON.Coded {
        public var bounced: Int64
        public var created: Int64
        public var delivered: Int64
        public var notSent: Int64
        public var sent: Int64
        public var undelivered: Int64

        public init(bounced: Int64, created: Int64, delivered: Int64, notSent: Int64, sent: Int64, undelivered: Int64) {
            self.bounced = bounced
            self.created = created
            self.delivered = delivered
            self.notSent = notSent
            self.sent = sent
            self.undelivered = undelivered
        }
    }
}
