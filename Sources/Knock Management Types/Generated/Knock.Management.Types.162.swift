public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateAudienceStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowUpdateAudienceStep.Settings
        public let type: Knock.Management.WorkflowUpdateAudienceStep.TypeValue
        public var conditions: Knock.Management.WorkflowUpdateAudienceStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowUpdateAudienceStep.Settings,
            conditions: Knock.Management.WorkflowUpdateAudienceStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .updateAudience
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowUpdateAudienceStep.Settings,
            type: Knock.Management.WorkflowUpdateAudienceStep.TypeValue,
            conditions: Knock.Management.WorkflowUpdateAudienceStep.Conditions?,
            description: String?,
            name: String?
        ) {
            self.ref = ref
            self.settings = settings
            self.type = type
            self.conditions = conditions
            self.description = description
            self.name = name
        }
    }
}

extension Knock.Management.WorkflowUpdateAudienceStep.Conditions {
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

extension Knock.Management.WorkflowUpdateAudienceStep.Settings.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add_to": .addTo
            case "remove_from": .removeFrom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addTo: "add_to"
        case .removeFrom: "remove_from"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowUpdateAudienceStep.Settings {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addTo
        case removeFrom
        case other(String)
    }
}

extension Knock.Management.WorkflowUpdateAudienceStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowUpdateAudienceStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowUpdateAudienceStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var action: Knock.Management.WorkflowUpdateAudienceStep.Settings.Action?
        public var audienceKey: String?

        public init(action: Knock.Management.WorkflowUpdateAudienceStep.Settings.Action? = nil, audienceKey: String? = nil) {
            self.action = action
            self.audienceKey = audienceKey
        }
    }
}

extension Knock.Management.WorkflowUpdateAudienceStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateAudience = "update_audience"
    }
}
