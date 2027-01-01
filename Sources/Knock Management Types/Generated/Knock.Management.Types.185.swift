public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailChannelSettings: Hashable, Sendable, JSON.Coded {
        public var bccAddress: String?
        public var ccAddress: String?
        public var cssInliningEnabled: Bool?
        public var fromAddress: String?
        public var fromName: String?
        public var jsonOverrides: String?
        public var linkTracking: Bool?
        public var openTracking: Bool?
        public var replyToAddress: String?
        public var toAddress: String?

        public init(
            bccAddress: String? = nil,
            ccAddress: String? = nil,
            cssInliningEnabled: Bool? = nil,
            fromAddress: String? = nil,
            fromName: String? = nil,
            jsonOverrides: String? = nil,
            linkTracking: Bool? = nil,
            openTracking: Bool? = nil,
            replyToAddress: String? = nil,
            toAddress: String? = nil
        ) {
            self.bccAddress = bccAddress
            self.ccAddress = ccAddress
            self.cssInliningEnabled = cssInliningEnabled
            self.fromAddress = fromAddress
            self.fromName = fromName
            self.jsonOverrides = jsonOverrides
            self.linkTracking = linkTracking
            self.openTracking = openTracking
            self.replyToAddress = replyToAddress
            self.toAddress = toAddress
        }
    }
}
