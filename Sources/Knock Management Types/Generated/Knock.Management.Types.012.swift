public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShowWorkflowResponse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public var sha: String
        public var steps: [Knock.Management.WorkflowStep]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var valid: Bool
        public var categories: [String]?
        public var conditions: Knock.Management.ShowWorkflowResponse.Conditions?
        public var createdBy: Knock.Management.ShowWorkflowResponse.CreatedBy?
        public var description: String?
        public var exitCriteria: [Knock.Management.ShowWorkflowResponse.ExitCriteria]?
        public var settings: Knock.Management.ShowWorkflowResponse.Settings?
        public var tags: [String]?
        public var triggerDataJsonSchema: JSON?
        public var triggerEvents: [Knock.Management.WorkflowTriggerEvents]?
        public var triggerFrequency: Knock.Management.ShowWorkflowResponse.TriggerFrequency?
        public var updatedBy: Knock.Management.ShowWorkflowResponse.UpdatedBy?

        public init(
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            sha: String,
            steps: [Knock.Management.WorkflowStep],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            valid: Bool,
            categories: [String]? = nil,
            conditions: Knock.Management.ShowWorkflowResponse.Conditions? = nil,
            createdBy: Knock.Management.ShowWorkflowResponse.CreatedBy? = nil,
            description: String? = nil,
            exitCriteria: [Knock.Management.ShowWorkflowResponse.ExitCriteria]? = nil,
            settings: Knock.Management.ShowWorkflowResponse.Settings? = nil,
            tags: [String]? = nil,
            triggerDataJsonSchema: JSON? = nil,
            triggerEvents: [Knock.Management.WorkflowTriggerEvents]? = nil,
            triggerFrequency: Knock.Management.ShowWorkflowResponse.TriggerFrequency? = nil,
            updatedBy: Knock.Management.ShowWorkflowResponse.UpdatedBy? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.sha = sha
            self.steps = steps
            self.updatedAt = updatedAt
            self.valid = valid
            self.categories = categories
            self.conditions = conditions
            self.createdBy = createdBy
            self.description = description
            self.exitCriteria = exitCriteria
            self.settings = settings
            self.tags = tags
            self.triggerDataJsonSchema = triggerDataJsonSchema
            self.triggerEvents = triggerEvents
            self.triggerFrequency = triggerFrequency
            self.updatedBy = updatedBy
        }
    }
}

extension Knock.Management.ShowWorkflowResponse.Conditions {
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

extension Knock.Management.ShowWorkflowResponse.CreatedBy {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["id", "email", "created_at", "updated_at"]) { return .memberUser(try Knock.Management.MemberUser.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .memberUser(let value): try Knock.Management.MemberUser.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.ShowWorkflowResponse.ExitCriteria.Event {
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

extension Knock.Management.ShowWorkflowResponse.ExitCriteria {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case goalCompletedEvent(Knock.Management.GoalCompletedEvent)
        indirect case exitCriteriaIntegrationSourceEvent(Knock.Management.ExitCriteriaIntegrationSourceEvent)
        indirect case workflowWaitForEventAudienceEvent(Knock.Management.WorkflowWaitForEventAudienceEvent)
        case other(JSON)
    }
}

extension Knock.Management.ShowWorkflowResponse.TriggerFrequency {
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

extension Knock.Management.ShowWorkflowResponse.UpdatedBy {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["id", "email", "created_at", "updated_at"]) { return .memberUser(try Knock.Management.MemberUser.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .memberUser(let value): try Knock.Management.MemberUser.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.ShowWorkflowResponse {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.ShowWorkflowResponse {
    public enum CreatedBy: Hashable, Sendable, JSON.Coded {
        indirect case memberUser(Knock.Management.MemberUser)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.ShowWorkflowResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExitCriteria: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.ShowWorkflowResponse.ExitCriteria.Event
        public var matchConditions: [Knock.Management.ConditionGroup]?

        public init(event: Knock.Management.ShowWorkflowResponse.ExitCriteria.Event, matchConditions: [Knock.Management.ConditionGroup]? = nil) {
            self.event = event
            self.matchConditions = matchConditions
        }
    }
}

extension Knock.Management.ShowWorkflowResponse {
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

extension Knock.Management.ShowWorkflowResponse {
    public enum TriggerFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyTrigger
        case oncePerRecipient
        case oncePerRecipientPerTenant
        case other(String)
    }
}

extension Knock.Management.ShowWorkflowResponse {
    public enum UpdatedBy: Hashable, Sendable, JSON.Coded {
        indirect case memberUser(Knock.Management.MemberUser)
        indirect case any(JSON)
        case other(JSON)
    }
}
