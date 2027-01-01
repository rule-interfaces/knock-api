public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DelayTimeWindow: Hashable, Sendable, JSON.Coded {
        public var day: Knock.Management.DelayTimeWindow.Day
        public var type: Knock.Management.DelayTimeWindow.TypeValue
        public var from: String?
        public var until: String?

        public init(day: Knock.Management.DelayTimeWindow.Day, type: Knock.Management.DelayTimeWindow.TypeValue, from: String? = nil, until: String? = nil) {
            self.day = day
            self.type = type
            self.from = from
            self.until = until
        }
    }
}

extension Knock.Management.DelayTimeWindow.Day {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            case "sunday": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .sunday: "sunday"
        case .other(let value): value
        }
    }
}

extension Knock.Management.DelayTimeWindow.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Knock.Management.DelayTimeWindow {
    public enum Day: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}

extension Knock.Management.DelayTimeWindow {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}
