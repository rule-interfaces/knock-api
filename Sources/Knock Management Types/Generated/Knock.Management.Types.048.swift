public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushTemplate: Hashable, Sendable, JSON.Coded {
        public var settings: Knock.Management.PushTemplate.Settings
        public var textBody: String
        public var title: String?

        public init(settings: Knock.Management.PushTemplate.Settings, textBody: String, title: String? = nil) {
            self.settings = settings
            self.textBody = textBody
            self.title = title
        }
    }
}

extension Knock.Management.PushTemplate.Settings.DeliveryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "silent": .silent
            case "content": .content
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .silent: "silent"
        case .content: "content"
        case .other(let value): value
        }
    }
}

extension Knock.Management.PushTemplate.Settings {
    public enum DeliveryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silent
        case content
        case other(String)
    }
}

extension Knock.Management.PushTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var deliveryType: Knock.Management.PushTemplate.Settings.DeliveryType
        public var payloadOverrides: String?

        public init(deliveryType: Knock.Management.PushTemplate.Settings.DeliveryType, payloadOverrides: String? = nil) {
            self.deliveryType = deliveryType
            self.payloadOverrides = payloadOverrides
        }
    }
}
