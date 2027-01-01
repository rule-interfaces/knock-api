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
        public var connectionSettings: Knock.Management.Warehouse.ConnectionSettings?
        public var lastTestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            connectionStatus: Knock.Management.Warehouse.ConnectionStatus,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String,
            name: String,
            type: Knock.Management.Warehouse.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            connectionError: JSON? = nil,
            connectionSettings: Knock.Management.Warehouse.ConnectionSettings? = nil,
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

extension Knock.Management.Warehouse.ConnectionSettings {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["port", "host", "region", "username", "database", "cluster_identifier", "iam_role_arn"]) {
                    return .redshiftConnectionSettings(try Knock.Management.Warehouse.ConnectionSettings.RedshiftConnectionSettings.coder.parse(json: json))
                }
                if json.isObject && Knock.Management.has(json, ["port", "host", "client_id", "catalog", "http_path", "client_secret_set"]) {
                    return .databricksConnectionSettings(try Knock.Management.Warehouse.ConnectionSettings.DatabricksConnectionSettings.coder.parse(json: json))
                }
                if json.isObject && Knock.Management.has(json, ["port", "host", "username", "database", "password_set"]) {
                    return .postgresConnectionSettings(try Knock.Management.Warehouse.ConnectionSettings.PostgresConnectionSettings.coder.parse(json: json))
                }
                if json.isObject && Knock.Management.has(json, ["port", "host", "username", "database"]) {
                    return .snowflakeConnectionSettings(try Knock.Management.Warehouse.ConnectionSettings.SnowflakeConnectionSettings.coder.parse(json: json))
                }
                if json.isObject && Knock.Management.has(json, ["region", "project_id", "service_account_email", "service_account_key_set"]) {
                    return .bigQueryConnectionSettings(try Knock.Management.Warehouse.ConnectionSettings.BigQueryConnectionSettings.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redshiftConnectionSettings(let value): try Knock.Management.Warehouse.ConnectionSettings.RedshiftConnectionSettings.coder.json(value)
                case .snowflakeConnectionSettings(let value): try Knock.Management.Warehouse.ConnectionSettings.SnowflakeConnectionSettings.coder.json(value)
                case .postgresConnectionSettings(let value): try Knock.Management.Warehouse.ConnectionSettings.PostgresConnectionSettings.coder.json(value)
                case .bigQueryConnectionSettings(let value): try Knock.Management.Warehouse.ConnectionSettings.BigQueryConnectionSettings.coder.json(value)
                case .databricksConnectionSettings(let value): try Knock.Management.Warehouse.ConnectionSettings.DatabricksConnectionSettings.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.Warehouse.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedshiftConnectionSettings: Hashable, Sendable, JSON.Coded {
        public var clusterIdentifier: String
        public var database: String
        public var host: String
        public var iamRoleArn: String
        public var port: Int64
        public var region: String
        public var username: String
        public var sshPublicKey: String?
        public var sshTunnelHost: String?
        public var sshTunnelPort: Int64?
        public var sshTunnelUsername: String?

        public init(
            clusterIdentifier: String,
            database: String,
            host: String,
            iamRoleArn: String,
            port: Int64,
            region: String,
            username: String,
            sshPublicKey: String? = nil,
            sshTunnelHost: String? = nil,
            sshTunnelPort: Int64? = nil,
            sshTunnelUsername: String? = nil
        ) {
            self.clusterIdentifier = clusterIdentifier
            self.database = database
            self.host = host
            self.iamRoleArn = iamRoleArn
            self.port = port
            self.region = region
            self.username = username
            self.sshPublicKey = sshPublicKey
            self.sshTunnelHost = sshTunnelHost
            self.sshTunnelPort = sshTunnelPort
            self.sshTunnelUsername = sshTunnelUsername
        }
    }
}

extension Knock.Management.Warehouse.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeConnectionSettings: Hashable, Sendable, JSON.Coded {
        public var database: String
        public var host: String
        public var port: Int64
        public var username: String
        public var publicKey: String?

        public init(database: String, host: String, port: Int64, username: String, publicKey: String? = nil) {
            self.database = database
            self.host = host
            self.port = port
            self.username = username
            self.publicKey = publicKey
        }
    }
}

extension Knock.Management.Warehouse.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresConnectionSettings: Hashable, Sendable, JSON.Coded {
        public var database: String
        public var host: String
        public var passwordSet: Bool
        public var port: Int64
        public var username: String
        public var sshPublicKey: String?
        public var sshTunnelHost: String?
        public var sshTunnelPort: Int64?
        public var sshTunnelUsername: String?

        public init(
            database: String,
            host: String,
            passwordSet: Bool,
            port: Int64,
            username: String,
            sshPublicKey: String? = nil,
            sshTunnelHost: String? = nil,
            sshTunnelPort: Int64? = nil,
            sshTunnelUsername: String? = nil
        ) {
            self.database = database
            self.host = host
            self.passwordSet = passwordSet
            self.port = port
            self.username = username
            self.sshPublicKey = sshPublicKey
            self.sshTunnelHost = sshTunnelHost
            self.sshTunnelPort = sshTunnelPort
            self.sshTunnelUsername = sshTunnelUsername
        }
    }
}

extension Knock.Management.Warehouse.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryConnectionSettings: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var region: String
        public var serviceAccountEmail: String
        public var serviceAccountKeySet: Bool

        public init(projectId: String, region: String, serviceAccountEmail: String, serviceAccountKeySet: Bool) {
            self.projectId = projectId
            self.region = region
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAccountKeySet = serviceAccountKeySet
        }
    }
}

extension Knock.Management.Warehouse.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksConnectionSettings: Hashable, Sendable, JSON.Coded {
        public var catalog: String
        public var clientId: String
        public var clientSecretSet: Bool
        public var host: String
        public var httpPath: String
        public var port: Int64

        public init(catalog: String, clientId: String, clientSecretSet: Bool, host: String, httpPath: String, port: Int64) {
            self.catalog = catalog
            self.clientId = clientId
            self.clientSecretSet = clientSecretSet
            self.host = host
            self.httpPath = httpPath
            self.port = port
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
    public enum ConnectionSettings: Hashable, Sendable, JSON.Coded {
        indirect case redshiftConnectionSettings(Knock.Management.Warehouse.ConnectionSettings.RedshiftConnectionSettings)
        indirect case snowflakeConnectionSettings(Knock.Management.Warehouse.ConnectionSettings.SnowflakeConnectionSettings)
        indirect case postgresConnectionSettings(Knock.Management.Warehouse.ConnectionSettings.PostgresConnectionSettings)
        indirect case bigQueryConnectionSettings(Knock.Management.Warehouse.ConnectionSettings.BigQueryConnectionSettings)
        indirect case databricksConnectionSettings(Knock.Management.Warehouse.ConnectionSettings.DatabricksConnectionSettings)
        indirect case object(JSON)
        case other(JSON)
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
