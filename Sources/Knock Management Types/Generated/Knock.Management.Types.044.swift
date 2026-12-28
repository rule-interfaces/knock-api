public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsTemplate: Hashable, Sendable, JSON.Coded {
        public var textBody: String
        public var settings: Knock.Management.SmsTemplate.Settings?

        public init(textBody: String, settings: Knock.Management.SmsTemplate.Settings? = nil) {
            self.textBody = textBody
            self.settings = settings
        }
    }
}

extension Knock.Management.SmsTemplate.Settings {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try Knock.Management.SmsTemplate.Settings.Object.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Knock.Management.SmsTemplate.Settings.Object.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.SmsTemplate.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var payloadOverrides: String?
        public var toNumber: String?

        public init(payloadOverrides: String? = nil, toNumber: String? = nil) {
            self.payloadOverrides = payloadOverrides
            self.toNumber = toNumber
        }
    }
}

extension Knock.Management.SmsTemplate {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case object(Knock.Management.SmsTemplate.Settings.Object)
        indirect case any(JSON)
        case other(JSON)
    }
}
