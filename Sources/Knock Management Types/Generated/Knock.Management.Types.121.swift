public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSmsStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var template: Knock.Management.SmsTemplate
        public let type: Knock.Management.WorkflowSmsStep.TypeValue
        public var channelGroupKey: String?
        public var channelKey: String?
        public var channelOverrides: Knock.Management.WorkflowSmsStep.ChannelOverrides?
        public var channelType: String?
        public var conditions: Knock.Management.WorkflowSmsStep.Conditions?
        public var description: String?
        public var name: String?
        public var sendWindows: [Knock.Management.SendWindow]?

        public init(
            ref: String,
            template: Knock.Management.SmsTemplate,
            channelGroupKey: String? = nil,
            channelKey: String? = nil,
            channelOverrides: Knock.Management.WorkflowSmsStep.ChannelOverrides? = nil,
            channelType: String? = nil,
            conditions: Knock.Management.WorkflowSmsStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil,
            sendWindows: [Knock.Management.SendWindow]? = nil
        ) {
            self.ref = ref
            self.template = template
            self.channelGroupKey = channelGroupKey
            self.channelKey = channelKey
            self.channelOverrides = channelOverrides
            self.channelType = channelType
            self.conditions = conditions
            self.description = description
            self.name = name
            self.sendWindows = sendWindows
            self.type = .channel
        }

        private init(
            ref: String,
            template: Knock.Management.SmsTemplate,
            type: Knock.Management.WorkflowSmsStep.TypeValue,
            channelGroupKey: String?,
            channelKey: String?,
            channelOverrides: Knock.Management.WorkflowSmsStep.ChannelOverrides?,
            channelType: String?,
            conditions: Knock.Management.WorkflowSmsStep.Conditions?,
            description: String?,
            name: String?,
            sendWindows: [Knock.Management.SendWindow]?
        ) {
            self.ref = ref
            self.template = template
            self.type = type
            self.channelGroupKey = channelGroupKey
            self.channelKey = channelKey
            self.channelOverrides = channelOverrides
            self.channelType = channelType
            self.conditions = conditions
            self.description = description
            self.name = name
            self.sendWindows = sendWindows
        }
    }
}

extension Knock.Management.WorkflowSmsStep.ChannelOverrides {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .smsChannelSettings(try Knock.Management.SmsChannelSettings.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .smsChannelSettings(let value): try Knock.Management.SmsChannelSettings.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowSmsStep.Conditions {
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

extension Knock.Management.WorkflowSmsStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowSmsStep {
    public enum ChannelOverrides: Hashable, Sendable, JSON.Coded {
        indirect case smsChannelSettings(Knock.Management.SmsChannelSettings)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowSmsStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowSmsStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}
