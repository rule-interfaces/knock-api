public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSyncSource: Hashable, Sendable, JSON.Coded {
        public var mode: Knock.Management.WarehouseSyncSource.Mode
        public var name: String?
        public var query: String?
        public var schema: String?

        public init(mode: Knock.Management.WarehouseSyncSource.Mode, name: String? = nil, query: String? = nil, schema: String? = nil) {
            self.mode = mode
            self.name = name
            self.query = query
            self.schema = schema
        }
    }
}

extension Knock.Management.WarehouseSyncSource.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "relation": .relation
            case "sql": .sql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relation: "relation"
        case .sql: "sql"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSyncSource {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relation
        case sql
        case other(String)
    }
}
