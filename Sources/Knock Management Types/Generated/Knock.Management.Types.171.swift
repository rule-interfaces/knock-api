public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppFeedChannelSettings: Hashable, Sendable, JSON.Coded {
        public var linkTracking: Bool?

        public init(linkTracking: Bool? = nil) {
            self.linkTracking = linkTracking
        }
    }
}
