public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRecipientRunTriggerSource: Hashable, Sendable, JSON.Coded {
        public var type: Knock.WorkflowRecipientRunTriggerSource.TypeValue
        public var audienceKey: String?
        public var cancellationKey: String?
        public var scheduleId: String?

        public init(type: Knock.WorkflowRecipientRunTriggerSource.TypeValue, audienceKey: String? = nil, cancellationKey: String? = nil, scheduleId: String? = nil) {
            self.type = type
            self.audienceKey = audienceKey
            self.cancellationKey = cancellationKey
            self.scheduleId = scheduleId
        }
    }
}

extension Knock.WorkflowRecipientRunTriggerSource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "audience": .audience
            case "schedule": .schedule
            case "broadcast": .broadcast
            case "workflow_step": .workflowStep
            case "integration": .integration
            case "rehearsal": .rehearsal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .audience: "audience"
        case .schedule: "schedule"
        case .broadcast: "broadcast"
        case .workflowStep: "workflow_step"
        case .integration: "integration"
        case .rehearsal: "rehearsal"
        case .other(let value): value
        }
    }
}

extension Knock.WorkflowRecipientRunTriggerSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case audience
        case schedule
        case broadcast
        case workflowStep
        case integration
        case rehearsal
        case other(String)
    }
}
