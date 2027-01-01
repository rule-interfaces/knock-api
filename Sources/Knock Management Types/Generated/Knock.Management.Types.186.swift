public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        public var unit: Knock.Management.Duration.Unit
        public var value: Int64

        public init(unit: Knock.Management.Duration.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Knock.Management.Duration.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minutes": .minutes
            case "hours": .hours
            case "days": .days
            case "weeks": .weeks
            case "months": .months
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minutes: "minutes"
        case .hours: "hours"
        case .days: "days"
        case .weeks: "weeks"
        case .months: "months"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Duration {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minutes
        case hours
        case days
        case weeks
        case months
        case other(String)
    }
}
