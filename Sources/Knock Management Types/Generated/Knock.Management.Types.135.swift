public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeImageField: Hashable, Sendable, JSON.Coded {
        public var action: Knock.Management.MessageTypeTextField
        public var alt: Knock.Management.MessageTypeTextField
        public var key: String
        public let type: Knock.Management.MessageTypeImageField.TypeValue
        public var url: Knock.Management.MessageTypeUrlField
        public var label: String?
        public var settings: Knock.Management.MessageTypeImageField.Settings?

        public init(
            action: Knock.Management.MessageTypeTextField,
            alt: Knock.Management.MessageTypeTextField,
            key: String,
            url: Knock.Management.MessageTypeUrlField,
            label: String? = nil,
            settings: Knock.Management.MessageTypeImageField.Settings? = nil
        ) {
            self.action = action
            self.alt = alt
            self.key = key
            self.url = url
            self.label = label
            self.settings = settings
            self.type = .image
        }

        private init(
            action: Knock.Management.MessageTypeTextField,
            alt: Knock.Management.MessageTypeTextField,
            key: String,
            type: Knock.Management.MessageTypeImageField.TypeValue,
            url: Knock.Management.MessageTypeUrlField,
            label: String?,
            settings: Knock.Management.MessageTypeImageField.Settings?
        ) {
            self.action = action
            self.alt = alt
            self.key = key
            self.type = type
            self.url = url
            self.label = label
            self.settings = settings
        }
    }
}

extension Knock.Management.MessageTypeImageField.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.MessageTypeImageField {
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

extension Knock.Management.MessageTypeImageField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
