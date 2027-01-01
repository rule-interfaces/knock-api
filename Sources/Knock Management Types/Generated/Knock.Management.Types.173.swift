public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelGroupRuleRequest: Hashable, Sendable, JSON.Coded {
        public var channelKey: String
        public var ruleType: Knock.Management.ChannelGroupRuleRequest.RuleType
        public var argument: String?
        public var index: Int64?
        public var `operator`: Knock.Management.ChannelGroupRuleRequest.Operator?
        public var variable: String?

        public init(
            channelKey: String,
            ruleType: Knock.Management.ChannelGroupRuleRequest.RuleType,
            argument: String? = nil,
            index: Int64? = nil,
            operator: Knock.Management.ChannelGroupRuleRequest.Operator? = nil,
            variable: String? = nil
        ) {
            self.channelKey = channelKey
            self.ruleType = ruleType
            self.argument = argument
            self.index = index
            self.`operator` = `operator`
            self.variable = variable
        }
    }
}

extension Knock.Management.ChannelGroupRuleRequest.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equal_to": .equalTo
            case "not_equal_to": .notEqualTo
            case "greater_than": .greaterThan
            case "less_than": .lessThan
            case "greater_than_or_equal_to": .greaterThanOrEqualTo
            case "less_than_or_equal_to": .lessThanOrEqualTo
            case "contains": .contains
            case "not_contains": .notContains
            case "contains_all": .containsAll
            case "not_contains_all": .notContainsAll
            case "is_timestamp_before": .isTimestampBefore
            case "is_timestamp_on_or_after": .isTimestampOnOrAfter
            case "is_timestamp_between": .isTimestampBetween
            case "is_between": .isBetween
            case "empty": .empty
            case "not_empty": .notEmpty
            case "exists": .exists
            case "not_exists": .notExists
            case "is_timestamp": .isTimestamp
            case "is_timestamp_before_now": .isTimestampBeforeNow
            case "is_timestamp_on_or_after_now": .isTimestampOnOrAfterNow
            case "is_audience_member": .isAudienceMember
            case "is_not_audience_member": .isNotAudienceMember
            case "is_in_random_cohort": .isInRandomCohort
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equalTo: "equal_to"
        case .notEqualTo: "not_equal_to"
        case .greaterThan: "greater_than"
        case .lessThan: "less_than"
        case .greaterThanOrEqualTo: "greater_than_or_equal_to"
        case .lessThanOrEqualTo: "less_than_or_equal_to"
        case .contains: "contains"
        case .notContains: "not_contains"
        case .containsAll: "contains_all"
        case .notContainsAll: "not_contains_all"
        case .isTimestampBefore: "is_timestamp_before"
        case .isTimestampOnOrAfter: "is_timestamp_on_or_after"
        case .isTimestampBetween: "is_timestamp_between"
        case .isBetween: "is_between"
        case .empty: "empty"
        case .notEmpty: "not_empty"
        case .exists: "exists"
        case .notExists: "not_exists"
        case .isTimestamp: "is_timestamp"
        case .isTimestampBeforeNow: "is_timestamp_before_now"
        case .isTimestampOnOrAfterNow: "is_timestamp_on_or_after_now"
        case .isAudienceMember: "is_audience_member"
        case .isNotAudienceMember: "is_not_audience_member"
        case .isInRandomCohort: "is_in_random_cohort"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ChannelGroupRuleRequest.RuleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "if": .`if`
            case "unless": .unless
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`if`: "if"
        case .unless: "unless"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ChannelGroupRuleRequest {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equalTo
        case notEqualTo
        case greaterThan
        case lessThan
        case greaterThanOrEqualTo
        case lessThanOrEqualTo
        case contains
        case notContains
        case containsAll
        case notContainsAll
        case isTimestampBefore
        case isTimestampOnOrAfter
        case isTimestampBetween
        case isBetween
        case empty
        case notEmpty
        case exists
        case notExists
        case isTimestamp
        case isTimestampBeforeNow
        case isTimestampOnOrAfterNow
        case isAudienceMember
        case isNotAudienceMember
        case isInRandomCohort
        case other(String)
    }
}

extension Knock.Management.ChannelGroupRuleRequest {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `if`
        case unless
        case always
        case other(String)
    }
}
