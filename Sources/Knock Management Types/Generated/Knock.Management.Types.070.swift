public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelGroup: Hashable, Sendable, JSON.Coded {
        public var channelRules: [Knock.Management.ChannelGroupRule]
        public var channelType: Knock.Management.ChannelGroup.ChannelType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String
        public var name: String
        public var `operator`: Knock.Management.ChannelGroup.Operator
        public var source: Knock.Management.ChannelGroup.Source
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibleIn: [Knock.Management.ChannelGroup.VisibleIn]?

        public init(
            channelRules: [Knock.Management.ChannelGroupRule],
            channelType: Knock.Management.ChannelGroup.ChannelType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String,
            name: String,
            operator: Knock.Management.ChannelGroup.Operator,
            source: Knock.Management.ChannelGroup.Source,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibleIn: [Knock.Management.ChannelGroup.VisibleIn]? = nil
        ) {
            self.channelRules = channelRules
            self.channelType = channelType
            self.createdAt = createdAt
            self.key = key
            self.name = name
            self.`operator` = `operator`
            self.source = source
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.visibleIn = visibleIn
        }
    }
}

extension Knock.Management.ChannelGroup.ChannelType {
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

extension Knock.Management.ChannelGroup.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ChannelGroup.Source {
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

extension Knock.Management.ChannelGroup.VisibleIn {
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

extension Knock.Management.ChannelGroup {
    public enum ChannelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Knock.Management.ChannelGroup {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension Knock.Management.ChannelGroup {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension Knock.Management.ChannelGroup {
    public enum VisibleIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case broadcast
        case other(String)
    }
}
