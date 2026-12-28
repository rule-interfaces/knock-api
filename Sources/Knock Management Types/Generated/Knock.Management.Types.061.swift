public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReusableRequest: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var settings: Knock.Management.ReusableRequestSettings
        public let type: Knock.Management.ReusableRequest.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var conditions: Knock.Management.ReusableRequest.Conditions?
        public var description: String?
        public var name: String?
        public var sha: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            settings: Knock.Management.ReusableRequestSettings,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            conditions: Knock.Management.ReusableRequest.Conditions? = nil,
            description: String? = nil,
            name: String? = nil,
            sha: String? = nil
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.settings = settings
            self.updatedAt = updatedAt
            self.conditions = conditions
            self.description = description
            self.name = name
            self.sha = sha
            self.type = .httpFetch
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            settings: Knock.Management.ReusableRequestSettings,
            type: Knock.Management.ReusableRequest.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            conditions: Knock.Management.ReusableRequest.Conditions?,
            description: String?,
            name: String?,
            sha: String?
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.settings = settings
            self.type = type
            self.updatedAt = updatedAt
            self.conditions = conditions
            self.description = description
            self.name = name
            self.sha = sha
        }
    }
}

extension Knock.Management.ReusableRequest.Conditions {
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

extension Knock.Management.ReusableRequest.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.ReusableRequest {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.ReusableRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpFetch = "http_fetch"
    }
}
