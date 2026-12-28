public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatChannelSettings: Hashable, Sendable, JSON.Coded {
        public var emailBasedUserIdResolution: Bool?
        public var linkTracking: Bool?
        public var linkTrackingUsesShortLinks: Bool?

        public init(emailBasedUserIdResolution: Bool? = nil, linkTracking: Bool? = nil, linkTrackingUsesShortLinks: Bool? = nil) {
            self.emailBasedUserIdResolution = emailBasedUserIdResolution
            self.linkTracking = linkTracking
            self.linkTrackingUsesShortLinks = linkTrackingUsesShortLinks
        }
    }
}
