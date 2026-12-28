public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSSNSPushChannelDataFull: Hashable, Sendable, JSON.Coded {
        public var devices: [Knock.AWSSNSPushChannelDataFull.Devices]
        public var targetArns: [String]

        public init(devices: [Knock.AWSSNSPushChannelDataFull.Devices], targetArns: [String]) {
            self.devices = devices
            self.targetArns = targetArns
        }
    }
}

extension Knock.AWSSNSPushChannelDataFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Devices: Hashable, Sendable, JSON.Coded {
        public var targetArn: String
        public var locale: String?
        public var timezone: String?

        public init(targetArn: String, locale: String? = nil, timezone: String? = nil) {
            self.targetArn = targetArn
            self.locale = locale
            self.timezone = timezone
        }
    }
}
