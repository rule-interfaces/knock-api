public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeButtonField: Hashable, Sendable, JSON.Coded {
        public var action: Knock.Management.MessageTypeTextField
        public var key: String
        public var text: Knock.Management.MessageTypeTextField
        public let type: Knock.Management.MessageTypeButtonField.TypeValue
        public var label: String?
        public var settings: Knock.Management.MessageTypeButtonField.Settings?

        public init(
            action: Knock.Management.MessageTypeTextField,
            key: String,
            text: Knock.Management.MessageTypeTextField,
            label: String? = nil,
            settings: Knock.Management.MessageTypeButtonField.Settings? = nil
        ) {
            self.action = action
            self.key = key
            self.text = text
            self.label = label
            self.settings = settings
            self.type = .button
        }

        private init(
            action: Knock.Management.MessageTypeTextField,
            key: String,
            text: Knock.Management.MessageTypeTextField,
            type: Knock.Management.MessageTypeButtonField.TypeValue,
            label: String?,
            settings: Knock.Management.MessageTypeButtonField.Settings?
        ) {
            self.action = action
            self.key = key
            self.text = text
            self.type = type
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeButtonField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeButtonField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var placeholder: String?
        public var required: Bool?

        public init(description: String? = nil, placeholder: String? = nil, required: Bool? = nil) {
            self.description = description
            self.placeholder = placeholder
            self.required = required
        }
    }
}

extension Knock.Management.MessageTypeButtonField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case button
    }
}
