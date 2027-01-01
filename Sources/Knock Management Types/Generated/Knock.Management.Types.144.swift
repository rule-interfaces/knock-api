public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeUrlField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeUrlField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeUrlField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeUrlField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .url
        }

        private init(key: String, type: Knock.Management.MessageTypeUrlField.TypeValue, label: String?, settings: Knock.Management.MessageTypeUrlField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeUrlField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeUrlField {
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

extension Knock.Management.MessageTypeUrlField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
