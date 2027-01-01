public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWaitForEventWorkflowEvent: Hashable, Sendable, JSON.Coded {
        public var eventKey: Knock.Management.WorkflowWaitForEventWorkflowEvent.EventKey
        public let eventType: Knock.Management.WorkflowWaitForEventWorkflowEvent.EventType
        public var sourceKey: String

        public init(eventKey: Knock.Management.WorkflowWaitForEventWorkflowEvent.EventKey, sourceKey: String) {
            self.eventKey = eventKey
            self.sourceKey = sourceKey
            self.eventType = .workflow
        }

        private init(eventKey: Knock.Management.WorkflowWaitForEventWorkflowEvent.EventKey, eventType: Knock.Management.WorkflowWaitForEventWorkflowEvent.EventType, sourceKey: String) {
            self.eventKey = eventKey
            self.eventType = eventType
            self.sourceKey = sourceKey
        }
    }
}

extension Knock.Management.WorkflowWaitForEventWorkflowEvent.EventKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventWorkflowEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWaitForEventWorkflowEvent {
    public enum EventKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventWorkflowEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflow
    }
}
