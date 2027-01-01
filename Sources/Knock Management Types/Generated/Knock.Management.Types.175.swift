public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelEnvironmentSettings: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isSandbox: Bool
        public var isValid: Bool
        public var channelSettings: JSON?
        public var conditions: Knock.Management.ChannelEnvironmentSettings.Conditions?
        public var providerSecrets: [String: Knock.Management.ChannelEnvironmentSettings.ProviderSecrets]?
        public var providerSettings: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isSandbox: Bool,
            isValid: Bool,
            channelSettings: JSON? = nil,
            conditions: Knock.Management.ChannelEnvironmentSettings.Conditions? = nil,
            providerSecrets: [String: Knock.Management.ChannelEnvironmentSettings.ProviderSecrets]? = nil,
            providerSettings: JSON? = nil
        ) {
            self.id = id
            self.isSandbox = isSandbox
            self.isValid = isValid
            self.channelSettings = channelSettings
            self.conditions = conditions
            self.providerSecrets = providerSecrets
            self.providerSettings = providerSettings
        }
    }
}

extension Knock.Management.ChannelEnvironmentSettings.Conditions {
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

extension Knock.Management.ChannelEnvironmentSettings {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.ChannelEnvironmentSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderSecrets: Hashable, Sendable, JSON.Coded {
        public var set: Bool

        public init(set: Bool) {
            self.set = set
        }
    }
}
