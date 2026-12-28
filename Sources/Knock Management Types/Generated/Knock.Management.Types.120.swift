public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowChatStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var template: Knock.Management.ChatTemplate
        public let type: Knock.Management.WorkflowChatStep.TypeValue
        public var channelGroupKey: String?
        public var channelKey: String?
        public var channelOverrides: Knock.Management.WorkflowChatStep.ChannelOverrides?
        public var channelType: String?
        public var conditions: Knock.Management.WorkflowChatStep.Conditions?
        public var description: String?
        public var name: String?
        public var replyToConversationId: String?
        public var replyToMessageId: String?
        public var replyToStepRef: String?
        public var sendWindows: [Knock.Management.SendWindow]?

        public init(
            ref: String,
            template: Knock.Management.ChatTemplate,
            channelGroupKey: String? = nil,
            channelKey: String? = nil,
            channelOverrides: Knock.Management.WorkflowChatStep.ChannelOverrides? = nil,
            channelType: String? = nil,
            conditions: Knock.Management.WorkflowChatStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil,
            replyToConversationId: String? = nil,
            replyToMessageId: String? = nil,
            replyToStepRef: String? = nil,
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
            self.replyToConversationId = replyToConversationId
            self.replyToMessageId = replyToMessageId
            self.replyToStepRef = replyToStepRef
            self.sendWindows = sendWindows
            self.type = .channel
        }

        private init(
            ref: String,
            template: Knock.Management.ChatTemplate,
            type: Knock.Management.WorkflowChatStep.TypeValue,
            channelGroupKey: String?,
            channelKey: String?,
            channelOverrides: Knock.Management.WorkflowChatStep.ChannelOverrides?,
            channelType: String?,
            conditions: Knock.Management.WorkflowChatStep.Conditions?,
            description: String?,
            name: String?,
            replyToConversationId: String?,
            replyToMessageId: String?,
            replyToStepRef: String?,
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
            self.replyToConversationId = replyToConversationId
            self.replyToMessageId = replyToMessageId
            self.replyToStepRef = replyToStepRef
            self.sendWindows = sendWindows
        }
    }
}

extension Knock.Management.WorkflowChatStep.ChannelOverrides {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .chatChannelSettings(try Knock.Management.ChatChannelSettings.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatChannelSettings(let value): try Knock.Management.ChatChannelSettings.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowChatStep.Conditions {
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

extension Knock.Management.WorkflowChatStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowChatStep {
    public enum ChannelOverrides: Hashable, Sendable, JSON.Coded {
        indirect case chatChannelSettings(Knock.Management.ChatChannelSettings)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowChatStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowChatStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case channel
    }
}
