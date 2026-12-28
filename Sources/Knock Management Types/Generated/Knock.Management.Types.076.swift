public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Warehouse: Hashable, Sendable, JSON.Coded {
        public var connectionStatus: Knock.Management.Warehouse.ConnectionStatus
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String
        public var name: String
        public var type: Knock.Management.Warehouse.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var connectionError: JSON?
        public var connectionSettings: JSON?
        public var lastTestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            connectionStatus: Knock.Management.Warehouse.ConnectionStatus,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String,
            name: String,
            type: Knock.Management.Warehouse.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            connectionError: JSON? = nil,
            connectionSettings: JSON? = nil,
            lastTestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.connectionStatus = connectionStatus
            self.createdAt = createdAt
            self.key = key
            self.name = name
            self.type = type
            self.updatedAt = updatedAt
            self.connectionError = connectionError
            self.connectionSettings = connectionSettings
            self.lastTestedAt = lastTestedAt
        }
    }
}

extension Knock.Management.Warehouse.ConnectionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_configured": .notConfigured
            case "key_not_installed": .keyNotInstalled
            case "failed": .failed
            case "connecting": .connecting
            case "untested": .untested
            case "connected": .connected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notConfigured: "not_configured"
        case .keyNotInstalled: "key_not_installed"
        case .failed: "failed"
        case .connecting: "connecting"
        case .untested: "untested"
        case .connected: "connected"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Warehouse.TypeValue {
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

extension Knock.Management.Warehouse {
    public enum ConnectionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notConfigured
        case keyNotInstalled
        case failed
        case connecting
        case untested
        case connected
        case other(String)
    }
}

extension Knock.Management.Warehouse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redshift
        case snowflake
        case postgres
        case bigquery
        case databricks
        case other(String)
    }
}
