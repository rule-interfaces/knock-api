public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeNumberField: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Knock.Management.MessageTypeNumberField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeNumberField.Settings?

        public init(key: String, label: String? = nil, settings: Knock.Management.MessageTypeNumberField.Settings? = nil) {
            self.key = key
            self.label = label
            self.settings = settings
            self.type = .number
        }

        private init(key: String, type: Knock.Management.MessageTypeNumberField.TypeValue, label: String?, settings: Knock.Management.MessageTypeNumberField.Settings?) {
            self.key = key
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeNumberField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeNumberField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var `default`: Double?
        public var description: String?
        public var max: Double?
        public var min: Double?
        public var placeholder: String?
        public var required: Bool?
        public var unitLabel: String?

        public init(default: Double? = nil, description: String? = nil, max: Double? = nil, min: Double? = nil, placeholder: String? = nil, required: Bool? = nil, unitLabel: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.max = max
            self.min = min
            self.placeholder = placeholder
            self.required = required
            self.unitLabel = unitLabel
        }
    }
}

extension Knock.Management.MessageTypeNumberField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}
