public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWaitForEventRecipientEvent: Hashable, Sendable, JSON.Coded {
        public let eventType: Knock.Management.WorkflowWaitForEventRecipientEvent.EventType
        public var eventKey: String?

        public init(eventKey: String? = nil) {
            self.eventKey = eventKey
            self.eventType = .recipient
        }

        private init(eventType: Knock.Management.WorkflowWaitForEventRecipientEvent.EventType, eventKey: String?) {
            self.eventType = eventType
            self.eventKey = eventKey
        }
    }
}

extension Knock.Management.WorkflowWaitForEventRecipientEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWaitForEventRecipientEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recipient
    }
}
