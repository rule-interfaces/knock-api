public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSyncMapping: Hashable, Sendable, JSON.Coded {
        public var sourceColumn: String
        public var targetField: String
        public var onNull: Knock.Management.WarehouseSyncMapping.OnNull?

        public init(sourceColumn: String, targetField: String, onNull: Knock.Management.WarehouseSyncMapping.OnNull? = nil) {
            self.sourceColumn = sourceColumn
            self.targetField = targetField
            self.onNull = onNull
        }
    }
}

extension Knock.Management.WarehouseSyncMapping.OnNull {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set_null": .setNull
            case "preserve": .preserve
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .setNull: "set_null"
        case .preserve: "preserve"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSyncMapping {
    public enum OnNull: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case setNull
        case preserve
        case other(String)
    }
}
