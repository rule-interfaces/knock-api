public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelProvider: Hashable, Sendable, JSON.Coded {
        public var channelType: Knock.Management.ChannelProvider.ChannelType
        public var id: String
        public var name: String
        public var settings: [Knock.Management.ChannelProviderSetting]

        public init(channelType: Knock.Management.ChannelProvider.ChannelType, id: String, name: String, settings: [Knock.Management.ChannelProviderSetting]) {
            self.channelType = channelType
            self.id = id
            self.name = name
            self.settings = settings
        }
    }
}

extension Knock.Management.ChannelProvider.ChannelType {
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

extension Knock.Management.ChannelProvider {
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
