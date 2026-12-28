public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recipient: Knock.Recipient
        public var repeats: [Knock.ScheduleRepeatRule]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workflow: String
        @Named("__typename")
        public var typename: String?
        public var actor: Knock.Schedule.Actor?
        public var data: JSON?
        public var lastOccurrenceAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nextOccurrenceAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recipient: Knock.Recipient,
            repeats: [Knock.ScheduleRepeatRule],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workflow: String,
            typename: String? = nil,
            actor: Knock.Schedule.Actor? = nil,
            data: JSON? = nil,
            lastOccurrenceAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextOccurrenceAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenant: String? = nil
        ) {
            self.id = id
            self.insertedAt = insertedAt
            self.recipient = recipient
            self.repeats = repeats
            self.updatedAt = updatedAt
            self.workflow = workflow
            self.typename = typename
            self.actor = actor
            self.data = data
            self.lastOccurrenceAt = lastOccurrenceAt
            self.nextOccurrenceAt = nextOccurrenceAt
            self.tenant = tenant
        }
    }
}

extension Knock.Schedule.Actor {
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

extension Knock.Schedule {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipient(Knock.Recipient)
        indirect case any(JSON)
        case other(JSON)
    }
}
