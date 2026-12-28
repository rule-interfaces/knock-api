public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentDefaultsPreferenceSet: Hashable, Sendable, JSON.Coded {
        public var categories: JSON?
        public var channelTypes: JSON?
        public var channels: JSON?
        public var commercialSubscribed: Knock.Management.EnvironmentDefaultsPreferenceSet.CommercialSubscribed?
        public var workflows: JSON?

        public init(
            categories: JSON? = nil,
            channelTypes: JSON? = nil,
            channels: JSON? = nil,
            commercialSubscribed: Knock.Management.EnvironmentDefaultsPreferenceSet.CommercialSubscribed? = nil,
            workflows: JSON? = nil
        ) {
            self.categories = categories
            self.channelTypes = channelTypes
            self.channels = channels
            self.commercialSubscribed = commercialSubscribed
            self.workflows = workflows
        }
    }
}

extension Knock.Management.EnvironmentDefaultsPreferenceSet.CommercialSubscribed {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.EnvironmentDefaultsPreferenceSet {
    public enum CommercialSubscribed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}
