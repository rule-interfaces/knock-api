public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageAnalyticsBreakdown: Hashable, Sendable, JSON.Coded {
        public var channel: [String: Int64]
        public var channelType: [String: Int64]
        public var deliveryStatus: [String: Int64]
        public var engagementStatus: [String: Int64]
        public var guide: [String: Int64]
        public var workflow: [String: Int64]

        public init(channel: [String: Int64], channelType: [String: Int64], deliveryStatus: [String: Int64], engagementStatus: [String: Int64], guide: [String: Int64], workflow: [String: Int64]) {
            self.channel = channel
            self.channelType = channelType
            self.deliveryStatus = deliveryStatus
            self.engagementStatus = engagementStatus
            self.guide = guide
            self.workflow = workflow
        }
    }
}
