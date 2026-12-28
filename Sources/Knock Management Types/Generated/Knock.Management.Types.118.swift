public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowInAppFeedStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var template: Knock.Management.InAppFeedTemplate
        public let type: Knock.Management.WorkflowInAppFeedStep.TypeValue
        public var channelGroupKey: String?
        public var channelKey: String?
        public var channelOverrides: Knock.Management.WorkflowInAppFeedStep.ChannelOverrides?
        public var channelType: String?
        public var conditions: Knock.Management.WorkflowInAppFeedStep.Conditions?
        public var description: String?
        public var name: String?
        public var sendWindows: [Knock.Management.SendWindow]?

        public init(
            ref: String,
            template: Knock.Management.InAppFeedTemplate,
            channelGroupKey: String? = nil,
            channelKey: String? = nil,
            channelOverrides: Knock.Management.WorkflowInAppFeedStep.ChannelOverrides? = nil,
            channelType: String? = nil,
            conditions: Knock.Management.WorkflowInAppFeedStep.Conditions? = nil,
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
            template: Knock.Management.InAppFeedTemplate,
            type: Knock.Management.WorkflowInAppFeedStep.TypeValue,
            channelGroupKey: String?,
            channelKey: String?,
            channelOverrides: Knock.Management.WorkflowInAppFeedStep.ChannelOverrides?,
            channelType: String?,
            conditions: Knock.Management.WorkflowInAppFeedStep.Conditions?,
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

extension Knock.Management.WorkflowInAppFeedStep.ChannelOverrides {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .inAppFeedChannelSettings(try Knock.Management.InAppFeedChannelSettings.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inAppFeedChannelSettings(let value): try Knock.Management.InAppFeedChannelSettings.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowInAppFeedStep.Conditions {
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

extension Knock.Management.WorkflowInAppFeedStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowInAppFeedStep {
    public enum ChannelOverrides: Hashable, Sendable, JSON.Coded {
        indirect case inAppFeedChannelSettings(Knock.Management.InAppFeedChannelSettings)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowInAppFeedStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowInAppFeedStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}
