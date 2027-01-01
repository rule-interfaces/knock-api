public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalCondition: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.GoalCondition.Event
        public var matchConditions: [Knock.Management.ConditionGroup]?

        public init(event: Knock.Management.GoalCondition.Event, matchConditions: [Knock.Management.ConditionGroup]? = nil) {
            self.event = event
            self.matchConditions = matchConditions
        }
    }
}

extension Knock.Management.GoalCondition.Event {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event_type"] == .string("integration_source") {
                    return .workflowWaitForEventIntegrationSourceEvent(try Knock.Management.WorkflowWaitForEventIntegrationSourceEvent.coder.parse(json: json))
                }
                if json.isObject && json["event_type"] == .string("audience") {
                    return .workflowWaitForEventAudienceEvent(try Knock.Management.WorkflowWaitForEventAudienceEvent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowWaitForEventIntegrationSourceEvent(let value): try Knock.Management.WorkflowWaitForEventIntegrationSourceEvent.coder.json(value)
                case .workflowWaitForEventAudienceEvent(let value): try Knock.Management.WorkflowWaitForEventAudienceEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.GoalCondition {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case workflowWaitForEventIntegrationSourceEvent(Knock.Management.WorkflowWaitForEventIntegrationSourceEvent)
        indirect case workflowWaitForEventAudienceEvent(Knock.Management.WorkflowWaitForEventAudienceEvent)
        case other(JSON)
    }
}
