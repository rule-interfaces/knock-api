public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWaitForEventStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowWaitForEventStep.Settings
        public let type: Knock.Management.WorkflowWaitForEventStep.TypeValue
        public var conditions: Knock.Management.WorkflowWaitForEventStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowWaitForEventStep.Settings,
            conditions: Knock.Management.WorkflowWaitForEventStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .waitForEvent
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowWaitForEventStep.Settings,
            type: Knock.Management.WorkflowWaitForEventStep.TypeValue,
            conditions: Knock.Management.WorkflowWaitForEventStep.Conditions?,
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

extension Knock.Management.WorkflowWaitForEventStep.Conditions {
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

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object.ExpiresAfter {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .duration(try Knock.Management.Duration.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .duration(let value): try Knock.Management.Duration.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnTimeout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object {
    public enum ExpiresAfter: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchConditions: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.Condition]?
        public var `operator`: String?

        public init(conditions: [Knock.Management.Condition]? = nil, operator: String? = nil) {
            self.conditions = conditions
            self.`operator` = `operator`
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object {
    public enum OnMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object {
    public enum OnTimeout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2.ExpiresAfter {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .duration(try Knock.Management.Duration.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .duration(let value): try Knock.Management.Duration.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnTimeout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2 {
    public enum ExpiresAfter: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchConditions: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.Condition]?
        public var `operator`: String?

        public init(conditions: [Knock.Management.Condition]? = nil, operator: String? = nil) {
            self.conditions = conditions
            self.`operator` = `operator`
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2 {
    public enum OnMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object2 {
    public enum OnTimeout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3.ExpiresAfter {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .duration(try Knock.Management.Duration.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .duration(let value): try Knock.Management.Duration.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnTimeout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3 {
    public enum ExpiresAfter: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchConditions: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.Condition]?
        public var `operator`: String?

        public init(conditions: [Knock.Management.Condition]? = nil, operator: String? = nil) {
            self.conditions = conditions
            self.`operator` = `operator`
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3 {
    public enum OnMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object3 {
    public enum OnTimeout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4.ExpiresAfter {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .duration(try Knock.Management.Duration.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .duration(let value): try Knock.Management.Duration.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnTimeout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4 {
    public enum ExpiresAfter: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchConditions: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.Condition]?
        public var `operator`: String?

        public init(conditions: [Knock.Management.Condition]? = nil, operator: String? = nil) {
            self.conditions = conditions
            self.`operator` = `operator`
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4 {
    public enum OnMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object4 {
    public enum OnTimeout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5.ExpiresAfter {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .duration(try Knock.Management.Duration.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .duration(let value): try Knock.Management.Duration.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnTimeout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "halt": .halt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .halt: "halt"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5 {
    public enum ExpiresAfter: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchConditions: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.Condition]?
        public var `operator`: String?

        public init(conditions: [Knock.Management.Condition]? = nil, operator: String? = nil) {
            self.conditions = conditions
            self.`operator` = `operator`
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5 {
    public enum OnMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings.Object5 {
    public enum OnTimeout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case halt
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["event", "match_conditions"]) {
                    do throws(JSON.Error) {
                        return .object2(try Knock.Management.WorkflowWaitForEventStep.Settings.Object2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.Management.has(json, ["event", "match_conditions"]) {
                    return .object3(try Knock.Management.WorkflowWaitForEventStep.Settings.Object3.coder.parse(json: json))
                }
                if json.isObject && Knock.Management.has(json, ["event"]) {
                    do throws(JSON.Error) {
                        return .object(try Knock.Management.WorkflowWaitForEventStep.Settings.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.Management.has(json, ["event"]) {
                    do throws(JSON.Error) {
                        return .object4(try Knock.Management.WorkflowWaitForEventStep.Settings.Object4.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.Management.has(json, ["event"]) { return .object5(try Knock.Management.WorkflowWaitForEventStep.Settings.Object5.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Knock.Management.WorkflowWaitForEventStep.Settings.Object.coder.json(value)
                case .object2(let value): try Knock.Management.WorkflowWaitForEventStep.Settings.Object2.coder.json(value)
                case .object3(let value): try Knock.Management.WorkflowWaitForEventStep.Settings.Object3.coder.json(value)
                case .object4(let value): try Knock.Management.WorkflowWaitForEventStep.Settings.Object4.coder.json(value)
                case .object5(let value): try Knock.Management.WorkflowWaitForEventStep.Settings.Object5.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.WorkflowWaitForEventIntegrationSourceEvent
        public var expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object.ExpiresAfter?
        public var matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object.MatchConditions]?
        public var onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnMatch?
        public var onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnTimeout?

        public init(
            event: Knock.Management.WorkflowWaitForEventIntegrationSourceEvent,
            expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object.ExpiresAfter? = nil,
            matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object.MatchConditions]? = nil,
            onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnMatch? = nil,
            onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnTimeout? = nil
        ) {
            self.event = event
            self.expiresAfter = expiresAfter
            self.matchConditions = matchConditions
            self.onMatch = onMatch
            self.onTimeout = onTimeout
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.WorkflowWaitForEventMessageEvent
        public var matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object2.MatchConditions]
        public var expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object2.ExpiresAfter?
        public var onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnMatch?
        public var onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnTimeout?

        public init(
            event: Knock.Management.WorkflowWaitForEventMessageEvent,
            matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object2.MatchConditions],
            expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object2.ExpiresAfter? = nil,
            onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnMatch? = nil,
            onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnTimeout? = nil
        ) {
            self.event = event
            self.matchConditions = matchConditions
            self.expiresAfter = expiresAfter
            self.onMatch = onMatch
            self.onTimeout = onTimeout
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.WorkflowWaitForEventWorkflowEvent
        public var matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object3.MatchConditions]
        public var expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object3.ExpiresAfter?
        public var onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnMatch?
        public var onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnTimeout?

        public init(
            event: Knock.Management.WorkflowWaitForEventWorkflowEvent,
            matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object3.MatchConditions],
            expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object3.ExpiresAfter? = nil,
            onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnMatch? = nil,
            onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnTimeout? = nil
        ) {
            self.event = event
            self.matchConditions = matchConditions
            self.expiresAfter = expiresAfter
            self.onMatch = onMatch
            self.onTimeout = onTimeout
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object4: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.WorkflowWaitForEventAudienceEvent
        public var expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object4.ExpiresAfter?
        public var matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object4.MatchConditions]?
        public var onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnMatch?
        public var onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnTimeout?

        public init(
            event: Knock.Management.WorkflowWaitForEventAudienceEvent,
            expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object4.ExpiresAfter? = nil,
            matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object4.MatchConditions]? = nil,
            onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnMatch? = nil,
            onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnTimeout? = nil
        ) {
            self.event = event
            self.expiresAfter = expiresAfter
            self.matchConditions = matchConditions
            self.onMatch = onMatch
            self.onTimeout = onTimeout
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object5: Hashable, Sendable, JSON.Coded {
        public var event: Knock.Management.WorkflowWaitForEventRecipientEvent
        public var expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object5.ExpiresAfter?
        public var matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object5.MatchConditions]?
        public var onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnMatch?
        public var onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnTimeout?

        public init(
            event: Knock.Management.WorkflowWaitForEventRecipientEvent,
            expiresAfter: Knock.Management.WorkflowWaitForEventStep.Settings.Object5.ExpiresAfter? = nil,
            matchConditions: [Knock.Management.WorkflowWaitForEventStep.Settings.Object5.MatchConditions]? = nil,
            onMatch: Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnMatch? = nil,
            onTimeout: Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnTimeout? = nil
        ) {
            self.event = event
            self.expiresAfter = expiresAfter
            self.matchConditions = matchConditions
            self.onMatch = onMatch
            self.onTimeout = onTimeout
        }
    }
}

extension Knock.Management.WorkflowWaitForEventStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWaitForEventStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case object(Knock.Management.WorkflowWaitForEventStep.Settings.Object)
        indirect case object2(Knock.Management.WorkflowWaitForEventStep.Settings.Object2)
        indirect case object3(Knock.Management.WorkflowWaitForEventStep.Settings.Object3)
        indirect case object4(Knock.Management.WorkflowWaitForEventStep.Settings.Object4)
        indirect case object5(Knock.Management.WorkflowWaitForEventStep.Settings.Object5)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowWaitForEventStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitForEvent = "wait_for_event"
    }
}
