public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowEmailStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var template: Knock.Management.EmailTemplate
        public let type: Knock.Management.WorkflowEmailStep.TypeValue
        public var channelGroupKey: String?
        public var channelKey: String?
        public var channelOverrides: Knock.Management.WorkflowEmailStep.ChannelOverrides?
        public var channelType: String?
        public var conditions: Knock.Management.WorkflowEmailStep.Conditions?
        public var description: String?
        public var name: String?
        public var sendWindows: [Knock.Management.SendWindow]?

        public init(
            ref: String,
            template: Knock.Management.EmailTemplate,
            channelGroupKey: String? = nil,
            channelKey: String? = nil,
            channelOverrides: Knock.Management.WorkflowEmailStep.ChannelOverrides? = nil,
            channelType: String? = nil,
            conditions: Knock.Management.WorkflowEmailStep.Conditions? = nil,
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
            template: Knock.Management.EmailTemplate,
            type: Knock.Management.WorkflowEmailStep.TypeValue,
            channelGroupKey: String?,
            channelKey: String?,
            channelOverrides: Knock.Management.WorkflowEmailStep.ChannelOverrides?,
            channelType: String?,
            conditions: Knock.Management.WorkflowEmailStep.Conditions?,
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

extension Knock.Management.WorkflowEmailStep.ChannelOverrides {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .emailChannelSettings(try Knock.Management.EmailChannelSettings.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailChannelSettings(let value): try Knock.Management.EmailChannelSettings.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowEmailStep.Conditions {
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

extension Knock.Management.WorkflowEmailStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowEmailStep {
    public enum ChannelOverrides: Hashable, Sendable, JSON.Coded {
        indirect case emailChannelSettings(Knock.Management.EmailChannelSettings)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowEmailStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowEmailStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}
