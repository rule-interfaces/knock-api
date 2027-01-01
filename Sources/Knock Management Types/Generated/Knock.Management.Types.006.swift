public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variable: Hashable, Sendable, JSON.Coded {
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String
        public var type: Knock.Management.Variable.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var environment: String?
        public var environmentValues: [String: String?]?
        public var owner: Knock.Management.Variable.Owner?
        public var value: String?

        public init(
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String,
            type: Knock.Management.Variable.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            environment: String? = nil,
            environmentValues: [String: String?]? = nil,
            owner: Knock.Management.Variable.Owner? = nil,
            value: String? = nil
        ) {
            self.insertedAt = insertedAt
            self.key = key
            self.type = type
            self.updatedAt = updatedAt
            self.description = description
            self.environment = environment
            self.environmentValues = environmentValues
            self.owner = owner
            self.value = value
        }
    }
}

extension Knock.Management.Variable.Owner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Variable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Variable {
    public enum Owner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case other(String)
    }
}

extension Knock.Management.Variable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case secret
        case other(String)
    }
}
