public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var key: String
        public var name: String
        public var provider: String
        public var type: Knock.Management.Channel.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customIconUrl: String?
        public var description: String?
        public var environmentSettings: [String: Knock.Management.ChannelEnvironmentSettings]?
        public var visibility: Knock.Management.Channel.Visibility?
        public var visibleIn: [Knock.Management.Channel.VisibleIn]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            key: String,
            name: String,
            provider: String,
            type: Knock.Management.Channel.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customIconUrl: String? = nil,
            description: String? = nil,
            environmentSettings: [String: Knock.Management.ChannelEnvironmentSettings]? = nil,
            visibility: Knock.Management.Channel.Visibility? = nil,
            visibleIn: [Knock.Management.Channel.VisibleIn]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.key = key
            self.name = name
            self.provider = provider
            self.type = type
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.customIconUrl = customIconUrl
            self.description = description
            self.environmentSettings = environmentSettings
            self.visibility = visibility
            self.visibleIn = visibleIn
        }
    }
}

extension Knock.Management.Channel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "in_app": .inApp
            case "in_app_feed": .inAppFeed
            case "in_app_guide": .inAppGuide
            case "sms": .sms
            case "push": .push
            case "chat": .chat
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .inApp: "in_app"
        case .inAppFeed: "in_app_feed"
        case .inAppGuide: "in_app_guide"
        case .sms: "sms"
        case .push: "push"
        case .chat: "chat"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Channel.Visibility {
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

extension Knock.Management.Channel.VisibleIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflow": .workflow
            case "broadcast": .broadcast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflow: "workflow"
        case .broadcast: "broadcast"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Channel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case inApp
        case inAppFeed
        case inAppGuide
        case sms
        case push
        case chat
        case http
        case other(String)
    }
}

extension Knock.Management.Channel {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case other(String)
    }
}

extension Knock.Management.Channel {
    public enum VisibleIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case broadcast
        case other(String)
    }
}
