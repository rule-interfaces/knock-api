public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowInAppGuideStep: Hashable, Sendable, JSON.Coded {
        public let channelType: Knock.Management.WorkflowInAppGuideStep.ChannelType
        public var ref: String
        public let type: Knock.Management.WorkflowInAppGuideStep.TypeValue
        public var channelGroupKey: String?
        public var channelKey: String?
        public var conditions: Knock.Management.WorkflowInAppGuideStep.Conditions?
        public var description: String?
        public var guideKey: String?
        public var name: String?
        public var sendWindows: [Knock.Management.SendWindow]?

        public init(
            ref: String,
            channelGroupKey: String? = nil,
            channelKey: String? = nil,
            conditions: Knock.Management.WorkflowInAppGuideStep.Conditions? = nil,
            description: String? = nil,
            guideKey: String? = nil,
            name: String? = nil,
            sendWindows: [Knock.Management.SendWindow]? = nil
        ) {
            self.ref = ref
            self.channelGroupKey = channelGroupKey
            self.channelKey = channelKey
            self.conditions = conditions
            self.description = description
            self.guideKey = guideKey
            self.name = name
            self.sendWindows = sendWindows
            self.channelType = .inAppGuide
            self.type = .channel
        }

        private init(
            channelType: Knock.Management.WorkflowInAppGuideStep.ChannelType,
            ref: String,
            type: Knock.Management.WorkflowInAppGuideStep.TypeValue,
            channelGroupKey: String?,
            channelKey: String?,
            conditions: Knock.Management.WorkflowInAppGuideStep.Conditions?,
            description: String?,
            guideKey: String?,
            name: String?,
            sendWindows: [Knock.Management.SendWindow]?
        ) {
            self.channelType = channelType
            self.ref = ref
            self.type = type
            self.channelGroupKey = channelGroupKey
            self.channelKey = channelKey
            self.conditions = conditions
            self.description = description
            self.guideKey = guideKey
            self.name = name
            self.sendWindows = sendWindows
        }
    }
}

extension Knock.Management.WorkflowInAppGuideStep.ChannelType {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowInAppGuideStep.Conditions {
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

extension Knock.Management.WorkflowInAppGuideStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowInAppGuideStep {
    public enum ChannelType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inAppGuide = "in_app_guide"
    }
}

extension Knock.Management.WorkflowInAppGuideStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowInAppGuideStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}
