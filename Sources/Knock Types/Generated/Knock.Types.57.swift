import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleRepeatRule: Hashable, Sendable, JSON.Coded {
        public var frequency: Knock.ScheduleRepeatRule.Frequency
        @Named("__typename")
        public var typename: String?
        public var dayOfMonth: Int64?
        public var days: [Knock.ScheduleRepeatRule.Days]?
        public var hours: Int64?
        public var interval: Int64?
        public var minutes: Int64?

        public init(
            frequency: Knock.ScheduleRepeatRule.Frequency,
            typename: String? = nil,
            dayOfMonth: Int64? = nil,
            days: [Knock.ScheduleRepeatRule.Days]? = nil,
            hours: Int64? = nil,
            interval: Int64? = nil,
            minutes: Int64? = nil
        ) {
            self.frequency = frequency
            self.typename = typename
            self.dayOfMonth = dayOfMonth
            self.days = days
            self.hours = hours
            self.interval = interval
            self.minutes = minutes
        }
    }
}

extension Knock.ScheduleRepeatRule.Days {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mon": .mon
            case "tue": .tue
            case "wed": .wed
            case "thu": .thu
            case "fri": .fri
            case "sat": .sat
            case "sun": .sun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mon: "mon"
        case .tue: "tue"
        case .wed: "wed"
        case .thu: "thu"
        case .fri: "fri"
        case .sat: "sat"
        case .sun: "sun"
        case .other(let value): value
        }
    }
}

extension Knock.ScheduleRepeatRule.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            case "hourly": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .hourly: "hourly"
        case .other(let value): value
        }
    }
}

extension Knock.ScheduleRepeatRule {
    public enum Days: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mon
        case tue
        case wed
        case thu
        case fri
        case sat
        case sun
        case other(String)
    }
}

extension Knock.ScheduleRepeatRule {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case hourly
        case other(String)
    }
}
