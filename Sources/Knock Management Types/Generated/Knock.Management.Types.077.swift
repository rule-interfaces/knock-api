public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseRequest: Hashable, Sendable, JSON.Coded {
        public var connectionSettings: JSON?
        public var name: String?
        public var type: Knock.Management.WarehouseRequest.TypeValue?

        public init(connectionSettings: JSON? = nil, name: String? = nil, type: Knock.Management.WarehouseRequest.TypeValue? = nil) {
            self.connectionSettings = connectionSettings
            self.name = name
            self.type = type
        }
    }
}

extension Knock.Management.WarehouseRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redshift": .redshift
            case "snowflake": .snowflake
            case "postgres": .postgres
            case "bigquery": .bigquery
            case "databricks": .databricks
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redshift: "redshift"
        case .snowflake: "snowflake"
        case .postgres: "postgres"
        case .bigquery: "bigquery"
        case .databricks: "databricks"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redshift
        case snowflake
        case postgres
        case bigquery
        case databricks
        case other(String)
    }
}
