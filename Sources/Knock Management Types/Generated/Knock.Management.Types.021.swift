public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialRequest: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var name: String
        public var type: Knock.Management.PartialRequest.TypeValue
        public var description: String?
        public var iconName: String?
        public var inputSchema: [Knock.Management.PartialRequest.InputSchema]?
        public var tags: [String]?
        public var visualBlockEnabled: Bool?

        public init(
            content: String,
            name: String,
            type: Knock.Management.PartialRequest.TypeValue,
            description: String? = nil,
            iconName: String? = nil,
            inputSchema: [Knock.Management.PartialRequest.InputSchema]? = nil,
            tags: [String]? = nil,
            visualBlockEnabled: Bool? = nil
        ) {
            self.content = content
            self.name = name
            self.type = type
            self.description = description
            self.iconName = iconName
            self.inputSchema = inputSchema
            self.tags = tags
            self.visualBlockEnabled = visualBlockEnabled
        }
    }
}

extension Knock.Management.PartialRequest.InputSchema {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image") { return .messageTypeImageField(try Knock.Management.MessageTypeImageField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("button") { return .messageTypeButtonField(try Knock.Management.MessageTypeButtonField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_select") { return .messageTypeMultiSelectField(try Knock.Management.MessageTypeMultiSelectField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("select") { return .messageTypeSelectField(try Knock.Management.MessageTypeSelectField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") { return .messageTypeBooleanField(try Knock.Management.MessageTypeBooleanField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("color") { return .messageTypeColorField(try Knock.Management.MessageTypeColorField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json") { return .messageTypeJsonField(try Knock.Management.MessageTypeJsonField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("list") { return .messageTypeListField(try Knock.Management.MessageTypeListField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("markdown") { return .messageTypeMarkdownField(try Knock.Management.MessageTypeMarkdownField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .messageTypeNumberField(try Knock.Management.MessageTypeNumberField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .messageTypeTextField(try Knock.Management.MessageTypeTextField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("textarea") { return .messageTypeTextareaField(try Knock.Management.MessageTypeTextareaField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .messageTypeUrlField(try Knock.Management.MessageTypeUrlField.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageTypeBooleanField(let value): try Knock.Management.MessageTypeBooleanField.coder.json(value)
                case .messageTypeButtonField(let value): try Knock.Management.MessageTypeButtonField.coder.json(value)
                case .messageTypeColorField(let value): try Knock.Management.MessageTypeColorField.coder.json(value)
                case .messageTypeImageField(let value): try Knock.Management.MessageTypeImageField.coder.json(value)
                case .messageTypeJsonField(let value): try Knock.Management.MessageTypeJsonField.coder.json(value)
                case .messageTypeListField(let value): try Knock.Management.MessageTypeListField.coder.json(value)
                case .messageTypeMarkdownField(let value): try Knock.Management.MessageTypeMarkdownField.coder.json(value)
                case .messageTypeMultiSelectField(let value): try Knock.Management.MessageTypeMultiSelectField.coder.json(value)
                case .messageTypeNumberField(let value): try Knock.Management.MessageTypeNumberField.coder.json(value)
                case .messageTypeSelectField(let value): try Knock.Management.MessageTypeSelectField.coder.json(value)
                case .messageTypeTextField(let value): try Knock.Management.MessageTypeTextField.coder.json(value)
                case .messageTypeTextareaField(let value): try Knock.Management.MessageTypeTextareaField.coder.json(value)
                case .messageTypeUrlField(let value): try Knock.Management.MessageTypeUrlField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.PartialRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "text": .text
            case "json": .json
            case "markdown": .markdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .text: "text"
        case .json: "json"
        case .markdown: "markdown"
        case .other(let value): value
        }
    }
}

extension Knock.Management.PartialRequest {
    public enum InputSchema: Hashable, Sendable, JSON.Coded {
        indirect case messageTypeBooleanField(Knock.Management.MessageTypeBooleanField)
        indirect case messageTypeButtonField(Knock.Management.MessageTypeButtonField)
        indirect case messageTypeColorField(Knock.Management.MessageTypeColorField)
        indirect case messageTypeImageField(Knock.Management.MessageTypeImageField)
        indirect case messageTypeJsonField(Knock.Management.MessageTypeJsonField)
        indirect case messageTypeListField(Knock.Management.MessageTypeListField)
        indirect case messageTypeMarkdownField(Knock.Management.MessageTypeMarkdownField)
        indirect case messageTypeMultiSelectField(Knock.Management.MessageTypeMultiSelectField)
        indirect case messageTypeNumberField(Knock.Management.MessageTypeNumberField)
        indirect case messageTypeSelectField(Knock.Management.MessageTypeSelectField)
        indirect case messageTypeTextField(Knock.Management.MessageTypeTextField)
        indirect case messageTypeTextareaField(Knock.Management.MessageTypeTextareaField)
        indirect case messageTypeUrlField(Knock.Management.MessageTypeUrlField)
        case other(JSON)
    }
}

extension Knock.Management.PartialRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case text
        case json
        case markdown
        case other(String)
    }
}
