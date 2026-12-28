public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageEvent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var id: String
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recipient: Knock.RecipientReference
        public var type: Knock.MessageEvent.TypeValue
        public var data: JSON?

        public init(typename: String, id: String, insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, recipient: Knock.RecipientReference, type: Knock.MessageEvent.TypeValue, data: JSON? = nil) {
            self.typename = typename
            self.id = id
            self.insertedAt = insertedAt
            self.recipient = recipient
            self.type = type
            self.data = data
        }
    }
}

extension Knock.MessageEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message.created": .messageCreated
            case "message.queued": .messageQueued
            case "message.sent": .messageSent
            case "message.not_sent": .messageNotSent
            case "message.delivered": .messageDelivered
            case "message.delivery_attempted": .messageDeliveryAttempted
            case "message.undelivered": .messageUndelivered
            case "message.bounced": .messageBounced
            case "message.complaint": .messageComplaint
            case "message.read": .messageRead
            case "message.unread": .messageUnread
            case "message.seen": .messageSeen
            case "message.unseen": .messageUnseen
            case "message.archived": .messageArchived
            case "message.unarchived": .messageUnarchived
            case "message.interacted": .messageInteracted
            case "message.link_clicked": .messageLinkClicked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageCreated: "message.created"
        case .messageQueued: "message.queued"
        case .messageSent: "message.sent"
        case .messageNotSent: "message.not_sent"
        case .messageDelivered: "message.delivered"
        case .messageDeliveryAttempted: "message.delivery_attempted"
        case .messageUndelivered: "message.undelivered"
        case .messageBounced: "message.bounced"
        case .messageComplaint: "message.complaint"
        case .messageRead: "message.read"
        case .messageUnread: "message.unread"
        case .messageSeen: "message.seen"
        case .messageUnseen: "message.unseen"
        case .messageArchived: "message.archived"
        case .messageUnarchived: "message.unarchived"
        case .messageInteracted: "message.interacted"
        case .messageLinkClicked: "message.link_clicked"
        case .other(let value): value
        }
    }
}

extension Knock.MessageEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageCreated
        case messageQueued
        case messageSent
        case messageNotSent
        case messageDelivered
        case messageDeliveryAttempted
        case messageUndelivered
        case messageBounced
        case messageComplaint
        case messageRead
        case messageUnread
        case messageSeen
        case messageUnseen
        case messageArchived
        case messageUnarchived
        case messageInteracted
        case messageLinkClicked
        case other(String)
    }
}
