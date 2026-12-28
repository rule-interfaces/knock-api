public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalResourceAttachment: Hashable, Sendable, JSON.Coded {
        public var attributionWindowDays: Int64
        public var goalKey: String
        public var resourceKey: String
        public var resourceType: Knock.Management.GoalResourceAttachment.ResourceType

        public init(attributionWindowDays: Int64, goalKey: String, resourceKey: String, resourceType: Knock.Management.GoalResourceAttachment.ResourceType) {
            self.attributionWindowDays = attributionWindowDays
            self.goalKey = goalKey
            self.resourceKey = resourceKey
            self.resourceType = resourceType
        }
    }
}

extension Knock.Management.GoalResourceAttachment.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflow": .workflow
            case "guide": .guide
            case "broadcast": .broadcast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflow: "workflow"
        case .guide: "guide"
        case .broadcast: "broadcast"
        case .other(let value): value
        }
    }
}

extension Knock.Management.GoalResourceAttachment {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case guide
        case broadcast
        case other(String)
    }
}
