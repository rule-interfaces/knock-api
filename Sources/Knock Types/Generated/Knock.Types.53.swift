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
    public struct WorkflowRecipientRunDetail: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recipient: Knock.RecipientReference
        public var status: Knock.WorkflowRecipientRunDetail.Status
        public var triggerSource: Knock.WorkflowRecipientRunTriggerSource
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workflow: String
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var events: [Knock.WorkflowRecipientRunEvent]
        public var actor: Knock.WorkflowRecipientRunDetail.Actor?
        public var errorCount: Int64?
        public var tenant: String?

        public init(
            typename: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recipient: Knock.RecipientReference,
            status: Knock.WorkflowRecipientRunDetail.Status,
            triggerSource: Knock.WorkflowRecipientRunTriggerSource,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workflow: String,
            workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            events: [Knock.WorkflowRecipientRunEvent],
            actor: Knock.WorkflowRecipientRunDetail.Actor? = nil,
            errorCount: Int64? = nil,
            tenant: String? = nil
        ) {
            self.typename = typename
            self.id = id
            self.insertedAt = insertedAt
            self.recipient = recipient
            self.status = status
            self.triggerSource = triggerSource
            self.updatedAt = updatedAt
            self.workflow = workflow
            self.workflowRunId = workflowRunId
            self.events = events
            self.actor = actor
            self.errorCount = errorCount
            self.tenant = tenant
        }
    }
}

extension Knock.WorkflowRecipientRunDetail.Actor {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .recipientReference(try Knock.RecipientReference.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientReference(let value): try Knock.RecipientReference.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.WorkflowRecipientRunDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "processing": .processing
            case "paused": .paused
            case "completed": .completed
            case "cancelled": .cancelled
            case "exited": .exited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .processing: "processing"
        case .paused: "paused"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .exited: "exited"
        case .other(let value): value
        }
    }
}

extension Knock.WorkflowRecipientRunDetail {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.RecipientReference)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.WorkflowRecipientRunDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case processing
        case paused
        case completed
        case cancelled
        case exited
        case other(String)
    }
}
