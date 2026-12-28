public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String?
        public var actor: Knock.Activity.Actor?
        public var data: JSON?
        public var id: String?
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipient: Knock.Recipient?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            typename: String? = nil,
            actor: Knock.Activity.Actor? = nil,
            data: JSON? = nil,
            id: String? = nil,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipient: Knock.Recipient? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.typename = typename
            self.actor = actor
            self.data = data
            self.id = id
            self.insertedAt = insertedAt
            self.recipient = recipient
            self.updatedAt = updatedAt
        }
    }
}

extension Knock.Activity.Actor {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .recipient(try Knock.Recipient.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipient(let value): try Knock.Recipient.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Activity {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipient(Knock.Recipient)
        indirect case any(JSON)
        case other(JSON)
    }
}
