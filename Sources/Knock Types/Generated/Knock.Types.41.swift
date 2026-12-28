public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContents: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var data: Knock.MessageContents.Data
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var messageId: String

        public init(typename: String, data: Knock.MessageContents.Data, insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, messageId: String) {
            self.typename = typename
            self.data = data
            self.insertedAt = insertedAt
            self.messageId = messageId
        }
    }
}

extension Knock.MessageContents.Data {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["__typename", "html_body", "text_body", "subject_line", "from", "to"]) {
                    return .messageEmailContent(try Knock.MessageEmailContent.coder.parse(json: json))
                }
                if json.isObject && Knock.has(json, ["__typename", "title", "body", "token"]) { return .messagePushContent(try Knock.MessagePushContent.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["__typename", "to", "body"]) { return .messageSmsContent(try Knock.MessageSmsContent.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["__typename", "template", "connection"]) { return .messageChatContent(try Knock.MessageChatContent.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["__typename", "blocks"]) { return .messageInAppFeedContent(try Knock.MessageInAppFeedContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageEmailContent(let value): try Knock.MessageEmailContent.coder.json(value)
                case .messageSmsContent(let value): try Knock.MessageSmsContent.coder.json(value)
                case .messagePushContent(let value): try Knock.MessagePushContent.coder.json(value)
                case .messageChatContent(let value): try Knock.MessageChatContent.coder.json(value)
                case .messageInAppFeedContent(let value): try Knock.MessageInAppFeedContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.MessageContents {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case messageEmailContent(Knock.MessageEmailContent)
        indirect case messageSmsContent(Knock.MessageSmsContent)
        indirect case messagePushContent(Knock.MessagePushContent)
        indirect case messageChatContent(Knock.MessageChatContent)
        indirect case messageInAppFeedContent(Knock.MessageInAppFeedContent)
        case other(JSON)
    }
}
