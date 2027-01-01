public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeListField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeListField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeListField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeListField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .list
        }

        private init(key: String, type: Knock.Management.MessageTypeListField.TypeValue, label: String?, settings: Knock.Management.MessageTypeListField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeListField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeListField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: [JSON]?
        public var description: String?
        public var itemSchema: JSON?
        public var placeholder: String?
        public var required: Bool?

        public init(default: [JSON]? = nil, description: String? = nil, itemSchema: JSON? = nil, placeholder: String? = nil, required: Bool? = nil) {
            self.`default` = `default`
            self.description = description
            self.itemSchema = itemSchema
            self.placeholder = placeholder
            self.required = required
        }
    }
}

extension Knock.Management.MessageTypeListField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
