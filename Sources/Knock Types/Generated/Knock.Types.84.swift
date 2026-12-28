public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRecipientRunEvent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var event: String
        public var id: String
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Knock.WorkflowRecipientRunEvent.Status
        public var attempt: Int64?
        public var data: JSON?
        public var stepRef: String?
        public var stepType: String?

        public init(
            typename: String,
            event: String,
            id: String,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Knock.WorkflowRecipientRunEvent.Status,
            attempt: Int64? = nil,
            data: JSON? = nil,
            stepRef: String? = nil,
            stepType: String? = nil
        ) {
            self.typename = typename
            self.event = event
            self.id = id
            self.insertedAt = insertedAt
            self.status = status
            self.attempt = attempt
            self.data = data
            self.stepRef = stepRef
            self.stepType = stepType
        }
    }
}

extension Knock.WorkflowRecipientRunEvent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Knock.WorkflowRecipientRunEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case error
        case other(String)
    }
}
