public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelEnvironmentSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var channelSettings: JSON?
        public var conditions: Knock.Management.ChannelEnvironmentSettingsRequest.Conditions?
        public var isSandbox: Bool?
        public var providerSettings: JSON?

        public init(channelSettings: JSON? = nil, conditions: Knock.Management.ChannelEnvironmentSettingsRequest.Conditions? = nil, isSandbox: Bool? = nil, providerSettings: JSON? = nil) {
            self.channelSettings = channelSettings
            self.conditions = conditions
            self.isSandbox = isSandbox
            self.providerSettings = providerSettings
        }
    }
}

extension Knock.Management.ChannelEnvironmentSettingsRequest.Conditions {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .conditionGroup(try Knock.Management.ConditionGroup.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conditionGroup(let value): try Knock.Management.ConditionGroup.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.ChannelEnvironmentSettingsRequest {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}
