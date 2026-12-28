public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct MessageTypeSelectField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var settings: Knock.Management.MessageTypeSelectField.Settings
        public let type: Knock.Management.MessageTypeSelectField.TypeValue
        public var label: String?

        public init(key: String, settings: Knock.Management.MessageTypeSelectField.Settings, label: String? = nil) {
            self.key = key
            self.settings = settings
            self.label = label
            self.type = .select
        }

        private init(key: String, settings: Knock.Management.MessageTypeSelectField.Settings, type: Knock.Management.MessageTypeSelectField.TypeValue, label: String?) {
            self.key = key
            self.settings = settings
            self.type = type
            self.label = label
        }
    }
}

extension Knock.Management.MessageTypeSelectField.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?

        public init(value: String, label: String? = nil) {
            self.value = value
            self.label = label
        }
    }
}

extension Knock.Management.MessageTypeSelectField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeSelectField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: String?
        public var description: String?
        public var options: [Knock.Management.MessageTypeSelectField.Settings.Options]?
        public var placeholder: String?
        public var required: Bool?

        public init(default: String? = nil, description: String? = nil, options: [Knock.Management.MessageTypeSelectField.Settings.Options]? = nil, placeholder: String? = nil, required: Bool? = nil) {
            self.`default` = `default`
            self.description = description
            self.options = options
            self.placeholder = placeholder
            self.required = required
        }
    }
}

extension Knock.Management.MessageTypeSelectField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case select
    }
}
