public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceCenterConfigRow: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Knock.PreferenceCenterConfigRow.TypeValue
        public var channelTypes: [Knock.PreferenceCenterConfigRow.ChannelTypes]?
        public var description: String?
        public var identifier: String?

        public init(
            name: String,
            type: Knock.PreferenceCenterConfigRow.TypeValue,
            channelTypes: [Knock.PreferenceCenterConfigRow.ChannelTypes]? = nil,
            description: String? = nil,
            identifier: String? = nil
        ) {
            self.name = name
            self.type = type
            self.channelTypes = channelTypes
            self.description = description
            self.identifier = identifier
        }
    }
}

extension Knock.PreferenceCenterConfigRow.ChannelTypes {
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
            case "log": .log
            case "deferred_log": .deferredLog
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
        case .log: "log"
        case .deferredLog: "deferred_log"
        case .other(let value): value
        }
    }
}

extension Knock.PreferenceCenterConfigRow.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflow": .workflow
            case "channel": .channel
            case "category": .category
            case "channel_types": .channelTypes
            case "commercial_subscribed": .commercialSubscribed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflow: "workflow"
        case .channel: "channel"
        case .category: "category"
        case .channelTypes: "channel_types"
        case .commercialSubscribed: "commercial_subscribed"
        case .other(let value): value
        }
    }
}

extension Knock.PreferenceCenterConfigRow {
    public enum ChannelTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case inApp
        case inAppFeed
        case inAppGuide
        case sms
        case push
        case chat
        case http
        case log
        case deferredLog
        case other(String)
    }
}

extension Knock.PreferenceCenterConfigRow {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case channel
        case category
        case channelTypes
        case commercialSubscribed
        case other(String)
    }
}
