public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReusableRequestRequest: Hashable, Sendable, JSON.Coded {
        public var settings: Knock.Management.ReusableRequestSettings
        public let type: Knock.Management.ReusableRequestRequest.TypeValue
        public var conditions: Knock.Management.ReusableRequestRequest.Conditions?
        public var description: String?
        public var name: String?

        public init(settings: Knock.Management.ReusableRequestSettings, conditions: Knock.Management.ReusableRequestRequest.Conditions? = nil, description: String? = nil, name: String? = nil) {
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .httpFetch
        }

        private init(
            settings: Knock.Management.ReusableRequestSettings,
            type: Knock.Management.ReusableRequestRequest.TypeValue,
            conditions: Knock.Management.ReusableRequestRequest.Conditions?,
            description: String?,
            name: String?
        ) {
            self.settings = settings
            self.type = type
            self.conditions = conditions
            self.description = description
            self.name = name
        }
    }
}

extension Knock.Management.ReusableRequestRequest.Conditions {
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

extension Knock.Management.ReusableRequestRequest.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.ReusableRequestRequest {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.ReusableRequestRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpFetch = "http_fetch"
    }
}
