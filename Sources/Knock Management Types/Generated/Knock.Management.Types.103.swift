public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeJsonField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeJsonField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeJsonField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeJsonField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .json
        }

        private init(key: String, type: Knock.Management.MessageTypeJsonField.TypeValue, label: String?, settings: Knock.Management.MessageTypeJsonField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeJsonField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeJsonField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: JSON?
        public var description: String?
        public var placeholder: String?
        public var required: Bool?
        public var schema: JSON?

        public init(default: JSON? = nil, description: String? = nil, placeholder: String? = nil, required: Bool? = nil, schema: JSON? = nil) {
            self.`default` = `default`
            self.description = description
            self.placeholder = placeholder
            self.required = required
            self.schema = schema
        }
    }
}

extension Knock.Management.MessageTypeJsonField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}
