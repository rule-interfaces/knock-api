import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageInAppFeedContent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var blocks: [Knock.MessageInAppFeedContent.Blocks]

        public init(typename: String, blocks: [Knock.MessageInAppFeedContent.Blocks]) {
            self.typename = typename
            self.blocks = blocks
        }
    }
}

extension Knock.MessageInAppFeedContent.Blocks {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("button_set") { return .messageInAppFeedButtonSetBlock(try Knock.MessageInAppFeedButtonSetBlock.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["type", "name", "rendered", "content"]) { return .messageInAppFeedContentBlock(try Knock.MessageInAppFeedContentBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageInAppFeedContentBlock(let value): try Knock.MessageInAppFeedContentBlock.coder.json(value)
                case .messageInAppFeedButtonSetBlock(let value): try Knock.MessageInAppFeedButtonSetBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.MessageInAppFeedContent {
    public enum Blocks: Hashable, Sendable, JSON.Coded {
        indirect case messageInAppFeedContentBlock(Knock.MessageInAppFeedContentBlock)
        indirect case messageInAppFeedButtonSetBlock(Knock.MessageInAppFeedButtonSetBlock)
        case other(JSON)
    }
}
