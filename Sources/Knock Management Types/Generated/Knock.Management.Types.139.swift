public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideActivationUrlRule: Hashable, Sendable, JSON.Coded {
        public var argument: String
        public var directive: Knock.Management.GuideActivationUrlRule.Directive
        public var `operator`: Knock.Management.GuideActivationUrlRule.Operator
        public let variable: Knock.Management.GuideActivationUrlRule.Variable

        public init(argument: String, directive: Knock.Management.GuideActivationUrlRule.Directive, operator: Knock.Management.GuideActivationUrlRule.Operator) {
            self.argument = argument
            self.directive = directive
            self.`operator` = `operator`
            self.variable = .pathname
        }

        private init(
            argument: String,
            directive: Knock.Management.GuideActivationUrlRule.Directive,
            operator: Knock.Management.GuideActivationUrlRule.Operator,
            variable: Knock.Management.GuideActivationUrlRule.Variable
        ) {
            self.argument = argument
            self.directive = directive
            self.`operator` = `operator`
            self.variable = variable
        }
    }
}

extension Knock.Management.GuideActivationUrlRule.Directive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Knock.Management.GuideActivationUrlRule.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equal_to": .equalTo
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equalTo: "equal_to"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Knock.Management.GuideActivationUrlRule.Variable {
    public var description: String { rawValue }
}

extension Knock.Management.GuideActivationUrlRule {
    public enum Directive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Knock.Management.GuideActivationUrlRule {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equalTo
        case contains
        case other(String)
    }
}

extension Knock.Management.GuideActivationUrlRule {
    public enum Variable: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pathname
    }
}
