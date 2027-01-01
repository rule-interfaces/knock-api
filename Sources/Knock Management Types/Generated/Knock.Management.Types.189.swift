public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWaitForEventIntegrationSourceEvent: Hashable, Sendable, JSON.Coded {
        public var eventKey: String
        public let eventType: Knock.Management.WorkflowWaitForEventIntegrationSourceEvent.EventType
        public var integrationSourceKey: String
        public var recipientPath: String?

        public init(eventKey: String, integrationSourceKey: String, recipientPath: String? = nil) {
            self.eventKey = eventKey
            self.integrationSourceKey = integrationSourceKey
            self.recipientPath = recipientPath
            self.eventType = .integrationSource
        }

        private init(eventKey: String, eventType: Knock.Management.WorkflowWaitForEventIntegrationSourceEvent.EventType, integrationSourceKey: String, recipientPath: String?) {
            self.eventKey = eventKey
            self.eventType = eventType
            self.integrationSourceKey = integrationSourceKey
            self.recipientPath = recipientPath
        }
    }
}

extension Knock.Management.WorkflowWaitForEventIntegrationSourceEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWaitForEventIntegrationSourceEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSource = "integration_source"
    }
}
