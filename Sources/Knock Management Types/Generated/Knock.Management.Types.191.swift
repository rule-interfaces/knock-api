public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWaitForEventMessageEvent: Hashable, Sendable, JSON.Coded {
        public var eventKey: Knock.Management.WorkflowWaitForEventMessageEvent.EventKey
        public let eventType: Knock.Management.WorkflowWaitForEventMessageEvent.EventType
        public var sourceKey: String
        public var sourceType: Knock.Management.WorkflowWaitForEventMessageEvent.SourceType

        public init(eventKey: Knock.Management.WorkflowWaitForEventMessageEvent.EventKey, sourceKey: String, sourceType: Knock.Management.WorkflowWaitForEventMessageEvent.SourceType) {
            self.eventKey = eventKey
            self.sourceKey = sourceKey
            self.sourceType = sourceType
            self.eventType = .message
        }

        private init(
            eventKey: Knock.Management.WorkflowWaitForEventMessageEvent.EventKey,
            eventType: Knock.Management.WorkflowWaitForEventMessageEvent.EventType,
            sourceKey: String,
            sourceType: Knock.Management.WorkflowWaitForEventMessageEvent.SourceType
        ) {
            self.eventKey = eventKey
            self.eventType = eventType
            self.sourceKey = sourceKey
            self.sourceType = sourceType
        }
    }
}

extension Knock.Management.WorkflowWaitForEventMessageEvent.EventKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "queued": .queued
            case "sent": .sent
            case "not_sent": .notSent
            case "delivered": .delivered
            case "delivery_attempted": .deliveryAttempted
            case "undelivered": .undelivered
            case "bounced": .bounced
            case "complaint": .complaint
            case "read": .read
            case "unread": .unread
            case "seen": .seen
            case "unseen": .unseen
            case "archived": .archived
            case "unarchived": .unarchived
            case "interacted": .interacted
            case "link_clicked": .linkClicked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .queued: "queued"
        case .sent: "sent"
        case .notSent: "not_sent"
        case .delivered: "delivered"
        case .deliveryAttempted: "delivery_attempted"
        case .undelivered: "undelivered"
        case .bounced: "bounced"
        case .complaint: "complaint"
        case .read: "read"
        case .unread: "unread"
        case .seen: "seen"
        case .unseen: "unseen"
        case .archived: "archived"
        case .unarchived: "unarchived"
        case .interacted: "interacted"
        case .linkClicked: "link_clicked"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventMessageEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWaitForEventMessageEvent.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflow": .workflow
            case "broadcast": .broadcast
            case "guide": .guide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflow: "workflow"
        case .broadcast: "broadcast"
        case .guide: "guide"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventMessageEvent {
    public enum EventKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case queued
        case sent
        case notSent
        case delivered
        case deliveryAttempted
        case undelivered
        case bounced
        case complaint
        case read
        case unread
        case seen
        case unseen
        case archived
        case unarchived
        case interacted
        case linkClicked
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventMessageEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension Knock.Management.WorkflowWaitForEventMessageEvent {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case broadcast
        case guide
        case other(String)
    }
}
