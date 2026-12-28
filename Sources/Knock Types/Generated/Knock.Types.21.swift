public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushChannelDataDevicesOnly: Hashable, Sendable, JSON.Coded {
        public var devices: [Knock.PushChannelDataDevicesOnly.Devices]

        public init(devices: [Knock.PushChannelDataDevicesOnly.Devices]) {
            self.devices = devices
        }
    }
}

extension Knock.PushChannelDataDevicesOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Devices: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var locale: String?
        public var timezone: String?

        public init(token: String, locale: String? = nil, timezone: String? = nil) {
            self.token = token
            self.locale = locale
            self.timezone = timezone
        }
    }
}
