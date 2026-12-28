public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Block: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var name: String
        public var type: Knock.Block.TypeValue

        public init(content: String, name: String, type: Knock.Block.TypeValue) {
            self.content = content
            self.name = name
            self.type = type
        }
    }
}

extension Knock.Block.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "markdown": .markdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .markdown: "markdown"
        case .other(let value): value
        }
    }
}

extension Knock.Block {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case markdown
        case other(String)
    }
}
