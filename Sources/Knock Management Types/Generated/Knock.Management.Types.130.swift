public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateUserStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowUpdateUserStep.Settings
        public let type: Knock.Management.WorkflowUpdateUserStep.TypeValue
        public var conditions: Knock.Management.WorkflowUpdateUserStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowUpdateUserStep.Settings,
            conditions: Knock.Management.WorkflowUpdateUserStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .updateUser
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowUpdateUserStep.Settings,
            type: Knock.Management.WorkflowUpdateUserStep.TypeValue,
            conditions: Knock.Management.WorkflowUpdateUserStep.Conditions?,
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

extension Knock.Management.WorkflowUpdateUserStep.Conditions {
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

extension Knock.Management.WorkflowUpdateUserStep.Settings.RecipientMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current": .current
            case "reference": .reference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "current"
        case .reference: "reference"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowUpdateUserStep.Settings {
    public enum RecipientMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case reference
        case other(String)
    }
}

extension Knock.Management.WorkflowUpdateUserStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowUpdateUserStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowUpdateUserStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var recipientMode: Knock.Management.WorkflowUpdateUserStep.Settings.RecipientMode
        public var updateProperties: String
        public var recipientGid: String?

        public init(recipientMode: Knock.Management.WorkflowUpdateUserStep.Settings.RecipientMode, updateProperties: String, recipientGid: String? = nil) {
            self.recipientMode = recipientMode
            self.updateProperties = updateProperties
            self.recipientGid = recipientGid
        }
    }
}

extension Knock.Management.WorkflowUpdateUserStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateUser = "update_user"
    }
}
