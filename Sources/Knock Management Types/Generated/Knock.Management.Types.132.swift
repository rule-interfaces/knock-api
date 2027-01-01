public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeBooleanField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeBooleanField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeBooleanField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeBooleanField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .boolean
        }

        private init(key: String, type: Knock.Management.MessageTypeBooleanField.TypeValue, label: String?, settings: Knock.Management.MessageTypeBooleanField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeBooleanField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeBooleanField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var description: String?
        public var placeholder: String?
        public var required: Bool?

        public init(default: Bool? = nil, description: String? = nil, placeholder: String? = nil, required: Bool? = nil) {
            self.`default` = `default`
            self.description = description
            self.placeholder = placeholder
            self.required = required
        }
    }
}

extension Knock.Management.MessageTypeBooleanField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}
