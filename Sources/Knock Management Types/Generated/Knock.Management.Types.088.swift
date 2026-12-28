public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExitCriteriaIntegrationSourceEvent: Hashable, Sendable, JSON.Coded {
        public var eventKey: String
        public let eventType: Knock.Management.ExitCriteriaIntegrationSourceEvent.EventType
        public var integrationSourceKey: String
        public var recipientPath: String

        public init(eventKey: String, integrationSourceKey: String, recipientPath: String) {
            self.eventKey = eventKey
            self.integrationSourceKey = integrationSourceKey
            self.recipientPath = recipientPath
            self.eventType = .integrationSource
        }

        private init(eventKey: String, eventType: Knock.Management.ExitCriteriaIntegrationSourceEvent.EventType, integrationSourceKey: String, recipientPath: String) {
            self.eventKey = eventKey
            self.eventType = eventType
            self.integrationSourceKey = integrationSourceKey
            self.recipientPath = recipientPath
        }
    }
}

extension Knock.Management.ExitCriteriaIntegrationSourceEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.ExitCriteriaIntegrationSourceEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSource = "integration_source"
    }
}
