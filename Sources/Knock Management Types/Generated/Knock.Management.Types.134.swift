public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeColorField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeColorField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeColorField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeColorField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .color
        }

        private init(key: String, type: Knock.Management.MessageTypeColorField.TypeValue, label: String?, settings: Knock.Management.MessageTypeColorField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeColorField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeColorField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: String?
        public var description: String?
        public var placeholder: String?
        public var required: Bool?

        public init(default: String? = nil, description: String? = nil, placeholder: String? = nil, required: Bool? = nil) {
            self.`default` = `default`
            self.description = description
            self.placeholder = placeholder
            self.required = required
        }
    }
}

extension Knock.Management.MessageTypeColorField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case color
    }
}
