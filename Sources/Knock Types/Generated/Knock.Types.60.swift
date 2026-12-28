public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake)
    public struct Condition: Hashable, Sendable, JSON.Coded {
        public var `operator`: Knock.Condition.Operator
        public var variable: String
        public var argument: String?

        public init(operator: Knock.Condition.Operator, variable: String, argument: String? = nil) {
            self.`operator` = `operator`
            self.variable = variable
            self.argument = argument
        }
    }
}

extension Knock.Condition.Operator {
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
            case "empty": .empty
            case "not_empty": .notEmpty
            case "exists": .exists
            case "not_exists": .notExists
            case "contains_all": .containsAll
            case "not_contains_all": .notContainsAll
            case "is_timestamp": .isTimestamp
            case "is_not_timestamp": .isNotTimestamp
            case "is_timestamp_on_or_after": .isTimestampOnOrAfter
            case "is_timestamp_before": .isTimestampBefore
            case "is_timestamp_on_or_after_date": .isTimestampOnOrAfterDate
            case "is_timestamp_before_date": .isTimestampBeforeDate
            case "is_timestamp_between": .isTimestampBetween
            case "is_between": .isBetween
            case "is_audience_member": .isAudienceMember
            case "is_not_audience_member": .isNotAudienceMember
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
        case .empty: "empty"
        case .notEmpty: "not_empty"
        case .exists: "exists"
        case .notExists: "not_exists"
        case .containsAll: "contains_all"
        case .notContainsAll: "not_contains_all"
        case .isTimestamp: "is_timestamp"
        case .isNotTimestamp: "is_not_timestamp"
        case .isTimestampOnOrAfter: "is_timestamp_on_or_after"
        case .isTimestampBefore: "is_timestamp_before"
        case .isTimestampOnOrAfterDate: "is_timestamp_on_or_after_date"
        case .isTimestampBeforeDate: "is_timestamp_before_date"
        case .isTimestampBetween: "is_timestamp_between"
        case .isBetween: "is_between"
        case .isAudienceMember: "is_audience_member"
        case .isNotAudienceMember: "is_not_audience_member"
        case .other(let value): value
        }
    }
}

extension Knock.Condition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equalTo
        case notEqualTo
        case greaterThan
        case lessThan
        case greaterThanOrEqualTo
        case lessThanOrEqualTo
        case contains
        case notContains
        case empty
        case notEmpty
        case exists
        case notExists
        case containsAll
        case notContainsAll
        case isTimestamp
        case isNotTimestamp
        case isTimestampOnOrAfter
        case isTimestampBefore
        case isTimestampOnOrAfterDate
        case isTimestampBeforeDate
        case isTimestampBetween
        case isBetween
        case isAudienceMember
        case isNotAudienceMember
        case other(String)
    }
}
