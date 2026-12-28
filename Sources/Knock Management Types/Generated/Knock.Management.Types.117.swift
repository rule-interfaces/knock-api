public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWebhookStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var template: Knock.Management.WebhookTemplate
        public let type: Knock.Management.WorkflowWebhookStep.TypeValue
        public var channelGroupKey: String?
        public var channelKey: String?
        public var channelType: String?
        public var conditions: Knock.Management.WorkflowWebhookStep.Conditions?
        public var dataInputValuesStr: String?
        public var description: String?
        public var name: String?
        public var sendWindows: [Knock.Management.SendWindow]?

        public init(
            ref: String,
            template: Knock.Management.WebhookTemplate,
            channelGroupKey: String? = nil,
            channelKey: String? = nil,
            channelType: String? = nil,
            conditions: Knock.Management.WorkflowWebhookStep.Conditions? = nil,
            dataInputValuesStr: String? = nil,
            description: String? = nil,
            name: String? = nil,
            sendWindows: [Knock.Management.SendWindow]? = nil
        ) {
            self.ref = ref
            self.template = template
            self.channelGroupKey = channelGroupKey
            self.channelKey = channelKey
            self.channelType = channelType
            self.conditions = conditions
            self.dataInputValuesStr = dataInputValuesStr
            self.description = description
            self.name = name
            self.sendWindows = sendWindows
            self.type = .channel
        }

        private init(
            ref: String,
            template: Knock.Management.WebhookTemplate,
            type: Knock.Management.WorkflowWebhookStep.TypeValue,
            channelGroupKey: String?,
            channelKey: String?,
            channelType: String?,
            conditions: Knock.Management.WorkflowWebhookStep.Conditions?,
            dataInputValuesStr: String?,
            description: String?,
            name: String?,
            sendWindows: [Knock.Management.SendWindow]?
        ) {
            self.ref = ref
            self.template = template
            self.type = type
            self.channelGroupKey = channelGroupKey
            self.channelKey = channelKey
            self.channelType = channelType
            self.conditions = conditions
            self.dataInputValuesStr = dataInputValuesStr
            self.description = description
            self.name = name
            self.sendWindows = sendWindows
        }
    }
}

extension Knock.Management.WorkflowWebhookStep.Conditions {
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

extension Knock.Management.WorkflowWebhookStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWebhookStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWebhookStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}
