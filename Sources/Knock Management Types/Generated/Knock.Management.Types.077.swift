public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelGroupRequest: Hashable, Sendable, JSON.Coded {
        public var channelType: Knock.Management.ChannelGroupRequest.ChannelType
        public var name: String
        public var channelRules: [Knock.Management.ChannelGroupRuleRequest]?
        public var `operator`: Knock.Management.ChannelGroupRequest.Operator?
        public var visibleIn: [Knock.Management.ChannelGroupRequest.VisibleIn]?

        public init(
            channelType: Knock.Management.ChannelGroupRequest.ChannelType,
            name: String,
            channelRules: [Knock.Management.ChannelGroupRuleRequest]? = nil,
            operator: Knock.Management.ChannelGroupRequest.Operator? = nil,
            visibleIn: [Knock.Management.ChannelGroupRequest.VisibleIn]? = nil
        ) {
            self.channelType = channelType
            self.name = name
            self.channelRules = channelRules
            self.`operator` = `operator`
            self.visibleIn = visibleIn
        }
    }
}

extension Knock.Management.ChannelGroupRequest.ChannelType {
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

extension Knock.Management.ChannelGroupRequest.Operator {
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

extension Knock.Management.ChannelGroupRequest.VisibleIn {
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

extension Knock.Management.ChannelGroupRequest {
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

extension Knock.Management.ChannelGroupRequest {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension Knock.Management.ChannelGroupRequest {
    public enum VisibleIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case broadcast
        case other(String)
    }
}
