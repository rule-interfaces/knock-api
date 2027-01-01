public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var steps: [Knock.Management.WorkflowStep]
        public var categories: [String]?
        public var conditions: Knock.Management.WorkflowRequest.Conditions?
        public var description: String?
        public var exitCriteria: [Knock.Management.WorkflowRequest.ExitCriteria]?
        public var settings: Knock.Management.WorkflowRequest.Settings?
        public var tags: [String]?
        public var triggerDataJsonSchema: JSON?
        public var triggerEvents: [Knock.Management.WorkflowTriggerEvents]?
        public var triggerFrequency: Knock.Management.WorkflowRequest.TriggerFrequency?

        public init(
            name: String,
            steps: [Knock.Management.WorkflowStep],
            categories: [String]? = nil,
            conditions: Knock.Management.WorkflowRequest.Conditions? = nil,
            description: String? = nil,
            exitCriteria: [Knock.Management.WorkflowRequest.ExitCriteria]? = nil,
            settings: Knock.Management.WorkflowRequest.Settings? = nil,
            tags: [String]? = nil,
            triggerDataJsonSchema: JSON? = nil,
            triggerEvents: [Knock.Management.WorkflowTriggerEvents]? = nil,
            triggerFrequency: Knock.Management.WorkflowRequest.TriggerFrequency? = nil
        ) {
            self.name = name
            self.steps = steps
            self.categories = categories
            self.conditions = conditions
            self.description = description
            self.exitCriteria = exitCriteria
            self.settings = settings
            self.tags = tags
            self.triggerDataJsonSchema = triggerDataJsonSchema
            self.triggerEvents = triggerEvents
            self.triggerFrequency = triggerFrequency
        }
    }
}

extension Knock.Management.WorkflowRequest.Conditions {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .conditionGroup(try Knock.Management.ConditionGroup.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conditionGroup(let value): try Knock.Management.ConditionGroup.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowRequest.ExitCriteria.Event {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event_type"] == .string("integration_source") {
                    return .exitCriteriaIntegrationSourceEvent(try Knock.Management.ExitCriteriaIntegrationSourceEvent.coder.parse(json: json))
                }
                if json.isObject && json["event_type"] == .string("audience") {
                    return .workflowWaitForEventAudienceEvent(try Knock.Management.WorkflowWaitForEventAudienceEvent.coder.parse(json: json))
                }
                if json.isObject && json["event_type"] == .string("goal_completed") { return .goalCompletedEvent(try Knock.Management.GoalCompletedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .goalCompletedEvent(let value): try Knock.Management.GoalCompletedEvent.coder.json(value)
                case .exitCriteriaIntegrationSourceEvent(let value): try Knock.Management.ExitCriteriaIntegrationSourceEvent.coder.json(value)
                case .workflowWaitForEventAudienceEvent(let value): try Knock.Management.WorkflowWaitForEventAudienceEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowRequest.ExitCriteria {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case goalCompletedEvent(Knock.Management.GoalCompletedEvent)
        indirect case exitCriteriaIntegrationSourceEvent(Knock.Management.ExitCriteriaIntegrationSourceEvent)
        indirect case workflowWaitForEventAudienceEvent(Knock.Management.WorkflowWaitForEventAudienceEvent)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowRequest.TriggerFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "every_trigger": .everyTrigger
            case "once_per_recipient": .oncePerRecipient
            case "once_per_recipient_per_tenant": .oncePerRecipientPerTenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .everyTrigger: "every_trigger"
        case .oncePerRecipient: "once_per_recipient"
        case .oncePerRecipientPerTenant: "once_per_recipient_per_tenant"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowRequest {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExitCriteria: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.WorkflowRequest.ExitCriteria.Event
        public var matchConditions: [Knock.Management.ConditionGroup]?

        public init(event: Knock.Management.WorkflowRequest.ExitCriteria.Event, matchConditions: [Knock.Management.ConditionGroup]? = nil) {
            self.event = event
            self.matchConditions = matchConditions
        }
    }
}

extension Knock.Management.WorkflowRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var isCommercial: Bool?
        public var overridePreferences: Bool?

        public init(isCommercial: Bool? = nil, overridePreferences: Bool? = nil) {
            self.isCommercial = isCommercial
            self.overridePreferences = overridePreferences
        }
    }
}

extension Knock.Management.WorkflowRequest {
    public enum TriggerFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyTrigger
        case oncePerRecipient
        case oncePerRecipientPerTenant
        case other(String)
    }
}
