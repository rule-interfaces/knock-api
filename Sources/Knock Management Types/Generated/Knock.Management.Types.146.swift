public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideGroupDisplayInterval: Hashable, Sendable, JSON.Coded {
        public var unit: Knock.Management.GuideGroupDisplayInterval.Unit
        public var value: Int64

        public init(unit: Knock.Management.GuideGroupDisplayInterval.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Knock.Management.GuideGroupDisplayInterval.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minutes": .minutes
            case "hours": .hours
            case "days": .days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minutes: "minutes"
        case .hours: "hours"
        case .days: "days"
        case .other(let value): value
        }
    }
}

extension Knock.Management.GuideGroupDisplayInterval {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minutes
        case hours
        case days
        case other(String)
    }
}
