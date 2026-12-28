public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageType: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public var owner: Knock.Management.MessageType.Owner
        public var semver: String
        public var sha: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var valid: Bool
        public var variants: [Knock.Management.MessageTypeVariant]
        public var description: String?
        public var iconName: String?
        public var preview: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            owner: Knock.Management.MessageType.Owner,
            semver: String,
            sha: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            valid: Bool,
            variants: [Knock.Management.MessageTypeVariant],
            description: String? = nil,
            iconName: String? = nil,
            preview: String? = nil
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.owner = owner
            self.semver = semver
            self.sha = sha
            self.updatedAt = updatedAt
            self.valid = valid
            self.variants = variants
            self.description = description
            self.iconName = iconName
            self.preview = preview
        }
    }
}

extension Knock.Management.MessageType.Owner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Knock.Management.MessageType {
    public enum Owner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}
