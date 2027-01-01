public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailTemplate: Hashable, Sendable, JSON.Coded {
        public var settings: Knock.Management.EmailTemplate.Settings
        public var subject: String
        public var htmlBody: String?
        public var isMjml: Bool?
        public var previewText: String?
        public var textBody: String?
        public var visualBlocks: Knock.Management.EmailTemplate.VisualBlocks?

        public init(
            settings: Knock.Management.EmailTemplate.Settings,
            subject: String,
            htmlBody: String? = nil,
            isMjml: Bool? = nil,
            previewText: String? = nil,
            textBody: String? = nil,
            visualBlocks: Knock.Management.EmailTemplate.VisualBlocks? = nil
        ) {
            self.settings = settings
            self.subject = subject
            self.htmlBody = htmlBody
            self.isMjml = isMjml
            self.previewText = previewText
            self.textBody = textBody
            self.visualBlocks = visualBlocks
        }
    }
}

extension Knock.Management.EmailTemplate.VisualBlocks.List {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("partial") { return .emailPartialBlock(try Knock.Management.EmailPartialBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("button_set") { return .emailButtonSetBlock(try Knock.Management.EmailButtonSetBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("html") { return .emailHtmlBlock(try Knock.Management.EmailHtmlBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .emailImageBlock(try Knock.Management.EmailImageBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("markdown") { return .emailMarkdownBlock(try Knock.Management.EmailMarkdownBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("divider") { return .emailDividerBlock(try Knock.Management.EmailDividerBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailButtonSetBlock(let value): try Knock.Management.EmailButtonSetBlock.coder.json(value)
                case .emailDividerBlock(let value): try Knock.Management.EmailDividerBlock.coder.json(value)
                case .emailHtmlBlock(let value): try Knock.Management.EmailHtmlBlock.coder.json(value)
                case .emailImageBlock(let value): try Knock.Management.EmailImageBlock.coder.json(value)
                case .emailMarkdownBlock(let value): try Knock.Management.EmailMarkdownBlock.coder.json(value)
                case .emailPartialBlock(let value): try Knock.Management.EmailPartialBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.EmailTemplate.VisualBlocks {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Knock.Management.EmailTemplate.VisualBlocks.List.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Knock.Management.EmailTemplate.VisualBlocks.List.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.EmailTemplate.VisualBlocks {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case emailButtonSetBlock(Knock.Management.EmailButtonSetBlock)
        indirect case emailDividerBlock(Knock.Management.EmailDividerBlock)
        indirect case emailHtmlBlock(Knock.Management.EmailHtmlBlock)
        indirect case emailImageBlock(Knock.Management.EmailImageBlock)
        indirect case emailMarkdownBlock(Knock.Management.EmailMarkdownBlock)
        indirect case emailPartialBlock(Knock.Management.EmailPartialBlock)
        case other(JSON)
    }
}

extension Knock.Management.EmailTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var attachmentKey: String?
        public var layoutKey: String?
        public var preContent: String?

        public init(attachmentKey: String? = nil, layoutKey: String? = nil, preContent: String? = nil) {
            self.attachmentKey = attachmentKey
            self.layoutKey = layoutKey
            self.preContent = preContent
        }
    }
}

extension Knock.Management.EmailTemplate {
    public enum VisualBlocks: Hashable, Sendable, JSON.Coded {
        indirect case list([Knock.Management.EmailTemplate.VisualBlocks.List])
        indirect case any(JSON)
        case other(JSON)
    }
}
