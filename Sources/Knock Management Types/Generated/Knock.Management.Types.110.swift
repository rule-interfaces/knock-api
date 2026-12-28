public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeTextareaField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeTextareaField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeTextareaField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeTextareaField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .textarea
        }

        private init(key: String, type: Knock.Management.MessageTypeTextareaField.TypeValue, label: String?, settings: Knock.Management.MessageTypeTextareaField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeTextareaField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeTextareaField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: String?
        public var description: String?
        public var maxLength: Int64?
        public var minLength: Int64?
        public var placeholder: String?
        public var required: Bool?

        public init(default: String? = nil, description: String? = nil, maxLength: Int64? = nil, minLength: Int64? = nil, placeholder: String? = nil, required: Bool? = nil) {
            self.`default` = `default`
            self.description = description
            self.maxLength = maxLength
            self.minLength = minLength
            self.placeholder = placeholder
            self.required = required
        }
    }
}

extension Knock.Management.MessageTypeTextareaField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textarea
    }
}
