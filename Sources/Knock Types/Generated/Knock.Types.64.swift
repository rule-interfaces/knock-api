public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushChannelDataFull: Hashable, Sendable, JSON.Coded {
        public var devices: [Knock.PushChannelDataFull.Devices]
        public var tokens: [String]

        public init(devices: [Knock.PushChannelDataFull.Devices], tokens: [String]) {
            self.devices = devices
            self.tokens = tokens
        }
    }
}

extension Knock.PushChannelDataFull {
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
