public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var obfuscatedKey: String
        public var scope: Knock.Management.ApiKey.Scope
        public var type: Knock.Management.ApiKey.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            obfuscatedKey: String,
            scope: Knock.Management.ApiKey.Scope,
            type: Knock.Management.ApiKey.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.obfuscatedKey = obfuscatedKey
            self.scope = scope
            self.type = type
            self.updatedAt = updatedAt
            self.key = key
            self.name = name
        }
    }
}

extension Knock.Management.ApiKey.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "environment": .environment
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environment: "environment"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ApiKey.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "secret": .secret
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .secret: "secret"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ApiKey {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environment
        case user
        case other(String)
    }
}

extension Knock.Management.ApiKey {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secret
        case `public`
        case other(String)
    }
}
