public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsChannelSettings: Hashable, Sendable, JSON.Coded {
        public var jsonOverrides: String?
        public var linkTracking: Bool?

        public init(jsonOverrides: String? = nil, linkTracking: Bool? = nil) {
            self.jsonOverrides = jsonOverrides
            self.linkTracking = linkTracking
        }
    }
}
