public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendWindow: Hashable, Sendable, JSON.Coded {
        public var day: Knock.Management.SendWindow.Day
        public var type: Knock.Management.SendWindow.TypeValue
        public var from: String?
        public var until: String?

        public init(day: Knock.Management.SendWindow.Day, type: Knock.Management.SendWindow.TypeValue, from: String? = nil, until: String? = nil) {
            self.day = day
            self.type = type
            self.from = from
            self.until = until
        }
    }
}

extension Knock.Management.SendWindow.Day {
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

extension Knock.Management.SendWindow.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "do_not_send": .doNotSend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .doNotSend: "do_not_send"
        case .other(let value): value
        }
    }
}

extension Knock.Management.SendWindow {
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

extension Knock.Management.SendWindow {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case doNotSend
        case other(String)
    }
}
