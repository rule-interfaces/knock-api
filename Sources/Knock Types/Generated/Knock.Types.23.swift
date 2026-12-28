public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSSNSPushChannelDataDevicesOnly: Hashable, Sendable, JSON.Coded {
        public var devices: [Knock.AWSSNSPushChannelDataDevicesOnly.Devices]

        public init(devices: [Knock.AWSSNSPushChannelDataDevicesOnly.Devices]) {
            self.devices = devices
        }
    }
}

extension Knock.AWSSNSPushChannelDataDevicesOnly {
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
