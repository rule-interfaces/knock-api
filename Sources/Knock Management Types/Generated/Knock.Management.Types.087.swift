public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseRequest: Hashable, Sendable, JSON.Coded {
        public var connectionSettings: Knock.Management.WarehouseRequest.ConnectionSettings?
        public var name: String?
        public var type: Knock.Management.WarehouseRequest.TypeValue?

        public init(connectionSettings: Knock.Management.WarehouseRequest.ConnectionSettings? = nil, name: String? = nil, type: Knock.Management.WarehouseRequest.TypeValue? = nil) {
            self.connectionSettings = connectionSettings
            self.name = name
            self.type = type
        }
    }
}

extension Knock.Management.WarehouseRequest.ConnectionSettings {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .redshiftConnectionSettingsRequest(try Knock.Management.WarehouseRequest.ConnectionSettings.RedshiftConnectionSettingsRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .snowflakeConnectionSettingsRequest(try Knock.Management.WarehouseRequest.ConnectionSettings.SnowflakeConnectionSettingsRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .postgresConnectionSettingsRequest(try Knock.Management.WarehouseRequest.ConnectionSettings.PostgresConnectionSettingsRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .bigQueryConnectionSettingsRequest(try Knock.Management.WarehouseRequest.ConnectionSettings.BigQueryConnectionSettingsRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .databricksConnectionSettingsRequest(try Knock.Management.WarehouseRequest.ConnectionSettings.DatabricksConnectionSettingsRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redshiftConnectionSettingsRequest(let value): try Knock.Management.WarehouseRequest.ConnectionSettings.RedshiftConnectionSettingsRequest.coder.json(value)
                case .snowflakeConnectionSettingsRequest(let value): try Knock.Management.WarehouseRequest.ConnectionSettings.SnowflakeConnectionSettingsRequest.coder.json(value)
                case .postgresConnectionSettingsRequest(let value): try Knock.Management.WarehouseRequest.ConnectionSettings.PostgresConnectionSettingsRequest.coder.json(value)
                case .bigQueryConnectionSettingsRequest(let value): try Knock.Management.WarehouseRequest.ConnectionSettings.BigQueryConnectionSettingsRequest.coder.json(value)
                case .databricksConnectionSettingsRequest(let value): try Knock.Management.WarehouseRequest.ConnectionSettings.DatabricksConnectionSettingsRequest.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WarehouseRequest.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedshiftConnectionSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var clusterIdentifier: String?
        public var database: String?
        public var host: String?
        public var iamRoleArn: String?
        public var port: Int64?
        public var region: String?
        public var sshPublicKey: String?
        public var sshTunnelHost: String?
        public var sshTunnelPort: Int64?
        public var sshTunnelUsername: String?
        public var username: String?

        public init(
            clusterIdentifier: String? = nil,
            database: String? = nil,
            host: String? = nil,
            iamRoleArn: String? = nil,
            port: Int64? = nil,
            region: String? = nil,
            sshPublicKey: String? = nil,
            sshTunnelHost: String? = nil,
            sshTunnelPort: Int64? = nil,
            sshTunnelUsername: String? = nil,
            username: String? = nil
        ) {
            self.clusterIdentifier = clusterIdentifier
            self.database = database
            self.host = host
            self.iamRoleArn = iamRoleArn
            self.port = port
            self.region = region
            self.sshPublicKey = sshPublicKey
            self.sshTunnelHost = sshTunnelHost
            self.sshTunnelPort = sshTunnelPort
            self.sshTunnelUsername = sshTunnelUsername
            self.username = username
        }
    }
}

extension Knock.Management.WarehouseRequest.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeConnectionSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var database: String?
        public var host: String?
        public var port: Int64?
        public var publicKey: String?
        public var username: String?

        public init(database: String? = nil, host: String? = nil, port: Int64? = nil, publicKey: String? = nil, username: String? = nil) {
            self.database = database
            self.host = host
            self.port = port
            self.publicKey = publicKey
            self.username = username
        }
    }
}

extension Knock.Management.WarehouseRequest.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresConnectionSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var database: String?
        public var host: String?
        public var password: String?
        public var port: Int64?
        public var sshPublicKey: String?
        public var sshTunnelHost: String?
        public var sshTunnelPort: Int64?
        public var sshTunnelUsername: String?
        public var username: String?

        public init(
            database: String? = nil,
            host: String? = nil,
            password: String? = nil,
            port: Int64? = nil,
            sshPublicKey: String? = nil,
            sshTunnelHost: String? = nil,
            sshTunnelPort: Int64? = nil,
            sshTunnelUsername: String? = nil,
            username: String? = nil
        ) {
            self.database = database
            self.host = host
            self.password = password
            self.port = port
            self.sshPublicKey = sshPublicKey
            self.sshTunnelHost = sshTunnelHost
            self.sshTunnelPort = sshTunnelPort
            self.sshTunnelUsername = sshTunnelUsername
            self.username = username
        }
    }
}

extension Knock.Management.WarehouseRequest.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryConnectionSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var region: String?
        public var serviceAccountEmail: String?
        public var serviceAccountKey: String?

        public init(projectId: String? = nil, region: String? = nil, serviceAccountEmail: String? = nil, serviceAccountKey: String? = nil) {
            self.projectId = projectId
            self.region = region
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAccountKey = serviceAccountKey
        }
    }
}

extension Knock.Management.WarehouseRequest.ConnectionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksConnectionSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var catalog: String?
        public var clientId: String?
        public var clientSecret: String?
        public var host: String?
        public var httpPath: String?
        public var port: Int64?

        public init(catalog: String? = nil, clientId: String? = nil, clientSecret: String? = nil, host: String? = nil, httpPath: String? = nil, port: Int64? = nil) {
            self.catalog = catalog
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.host = host
            self.httpPath = httpPath
            self.port = port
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
    public enum ConnectionSettings: Hashable, Sendable, JSON.Coded {
        indirect case redshiftConnectionSettingsRequest(Knock.Management.WarehouseRequest.ConnectionSettings.RedshiftConnectionSettingsRequest)
        indirect case snowflakeConnectionSettingsRequest(Knock.Management.WarehouseRequest.ConnectionSettings.SnowflakeConnectionSettingsRequest)
        indirect case postgresConnectionSettingsRequest(Knock.Management.WarehouseRequest.ConnectionSettings.PostgresConnectionSettingsRequest)
        indirect case bigQueryConnectionSettingsRequest(Knock.Management.WarehouseRequest.ConnectionSettings.BigQueryConnectionSettingsRequest)
        indirect case databricksConnectionSettingsRequest(Knock.Management.WarehouseRequest.ConnectionSettings.DatabricksConnectionSettingsRequest)
        indirect case object(JSON)
        case other(JSON)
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
