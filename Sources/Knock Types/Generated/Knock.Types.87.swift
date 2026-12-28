public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageInAppFeedContentBlock: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var name: String
        public var rendered: String
        public var type: Knock.MessageInAppFeedContentBlock.TypeValue

        public init(content: String, name: String, rendered: String, type: Knock.MessageInAppFeedContentBlock.TypeValue) {
            self.content = content
            self.name = name
            self.rendered = rendered
            self.type = type
        }
    }
}

extension Knock.MessageInAppFeedContentBlock.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "markdown": .markdown
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .markdown: "markdown"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Knock.MessageInAppFeedContentBlock {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case markdown
        case text
        case other(String)
    }
}
