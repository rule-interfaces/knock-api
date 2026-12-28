public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var bulk: KnockContracts.API.V1.Tenants.Bulk { get }
            func list(_ query: KnockContracts.API.V1.Tenants.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListTenantsResponse
            func get(id: String, _ query: KnockContracts.API.V1.Tenants.Request.GetQuery) async throws(Knock.Failure) -> Knock.Tenant
            func set(id: String, _ query: KnockContracts.API.V1.Tenants.Request.SetQuery, _ request: KnockContracts.API.V1.Tenants.Request.Set) async throws(Knock.Failure) -> Knock.Tenant
            func delete(id: String) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Tenants: HTTP.Interface {}

extension KnockContracts.API.V1.Tenants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tenants"
        HTTP.Query.form(KnockContracts.API.V1.Tenants.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Tenants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tenants"
        \.id
        HTTP.Query.form(KnockContracts.API.V1.Tenants.Request.GetQuery.self)
    }
}

extension KnockContracts.API.V1.Tenants.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/tenants"
        \.id
        HTTP.Query.form(KnockContracts.API.V1.Tenants.Request.SetQuery.self)
        HTTP.Body.json(KnockContracts.API.V1.Tenants.Request.Set.self)
    }
}

extension KnockContracts.API.V1.Tenants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/tenants"
        \.id
    }
}

extension KnockContracts.API.V1.Tenants {
    public enum Request {}
}

extension KnockContracts.API.V1.Tenants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tenantId: String?
        public var name: String?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(tenantId: String? = nil, name: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.tenantId = tenantId
            self.name = name
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}

extension KnockContracts.API.V1.Tenants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resolveFullPreferenceSettings: Bool?

        public init(resolveFullPreferenceSettings: Bool? = nil) {
            self.resolveFullPreferenceSettings = resolveFullPreferenceSettings
        }
    }
}

extension KnockContracts.API.V1.Tenants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        public var resolveFullPreferenceSettings: Bool?

        public init(resolveFullPreferenceSettings: Bool? = nil) {
            self.resolveFullPreferenceSettings = resolveFullPreferenceSettings
        }
    }
}

extension KnockContracts.API.V1.Tenants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var channelData: KnockContracts.API.V1.Tenants.Request.Set.ChannelData?
        public var name: String?
        public var settings: KnockContracts.API.V1.Tenants.Request.Set.Settings?
        @Rest
        public var additional: [String: JSON]

        public init(
            channelData: KnockContracts.API.V1.Tenants.Request.Set.ChannelData? = nil,
            name: String? = nil,
            settings: KnockContracts.API.V1.Tenants.Request.Set.Settings? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.channelData = channelData
            self.name = name
            self.settings = settings
            self.additional = additional
        }
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set.ChannelData.InlineChannelDataRequest {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["tokens"]) { return .pushChannelDataTokensOnly(try Knock.PushChannelDataTokensOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["devices"]) {
                    do throws(JSON.Error) {
                        return .pushChannelDataDevicesOnly(try Knock.PushChannelDataDevicesOnly.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.has(json, ["target_arns"]) { return .awssnsPushChannelDataTargetArnsOnly(try Knock.AWSSNSPushChannelDataTargetARNsOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["devices"]) { return .awssnsPushChannelDataDevicesOnly(try Knock.AWSSNSPushChannelDataDevicesOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["player_ids"]) { return .oneSignalChannelDataPlayerIdsOnly(try Knock.OneSignalChannelDataPlayerIdsOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["connections"]) {
                    do throws(JSON.Error) {
                        return .slackChannelData(try Knock.SlackChannelData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.has(json, ["connections"]) {
                    do throws(JSON.Error) {
                        return .msTeamsChannelData(try Knock.MsTeamsChannelData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.has(json, ["connections"]) { return .discordChannelData(try Knock.DiscordChannelData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pushChannelDataTokensOnly(let value): try Knock.PushChannelDataTokensOnly.coder.json(value)
                case .pushChannelDataDevicesOnly(let value): try Knock.PushChannelDataDevicesOnly.coder.json(value)
                case .awssnsPushChannelDataTargetArnsOnly(let value): try Knock.AWSSNSPushChannelDataTargetARNsOnly.coder.json(value)
                case .awssnsPushChannelDataDevicesOnly(let value): try Knock.AWSSNSPushChannelDataDevicesOnly.coder.json(value)
                case .oneSignalChannelDataPlayerIdsOnly(let value): try Knock.OneSignalChannelDataPlayerIdsOnly.coder.json(value)
                case .slackChannelData(let value): try Knock.SlackChannelData.coder.json(value)
                case .msTeamsChannelData(let value): try Knock.MsTeamsChannelData.coder.json(value)
                case .discordChannelData(let value): try Knock.DiscordChannelData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set.ChannelData {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try JSON.coder.parse(json: json)) }
                if json.isObject { return .inlineChannelDataRequest(try JSON.Dictionary(KnockContracts.API.V1.Tenants.Request.Set.ChannelData.InlineChannelDataRequest.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .inlineChannelDataRequest(let value): try JSON.Dictionary(KnockContracts.API.V1.Tenants.Request.Set.ChannelData.InlineChannelDataRequest.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set.ChannelData {
    public enum InlineChannelDataRequest: Hashable, Sendable, JSON.Coded {
        indirect case pushChannelDataTokensOnly(Knock.PushChannelDataTokensOnly)
        indirect case pushChannelDataDevicesOnly(Knock.PushChannelDataDevicesOnly)
        indirect case awssnsPushChannelDataTargetArnsOnly(Knock.AWSSNSPushChannelDataTargetARNsOnly)
        indirect case awssnsPushChannelDataDevicesOnly(Knock.AWSSNSPushChannelDataDevicesOnly)
        indirect case oneSignalChannelDataPlayerIdsOnly(Knock.OneSignalChannelDataPlayerIdsOnly)
        indirect case slackChannelData(Knock.SlackChannelData)
        indirect case msTeamsChannelData(Knock.MsTeamsChannelData)
        indirect case discordChannelData(Knock.DiscordChannelData)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set.Settings.PreferenceSet {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try JSON.coder.parse(json: json)) }
                if json.isObject { return .preferenceSetRequest(try Knock.PreferenceSetRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .preferenceSetRequest(let value): try Knock.PreferenceSetRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var iconUrl: String?
        public var logoUrl: String?
        public var primaryColor: String?
        public var primaryColorContrast: String?

        public init(iconUrl: String? = nil, logoUrl: String? = nil, primaryColor: String? = nil, primaryColorContrast: String? = nil) {
            self.iconUrl = iconUrl
            self.logoUrl = logoUrl
            self.primaryColor = primaryColor
            self.primaryColorContrast = primaryColorContrast
        }
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set.Settings {
    public enum PreferenceSet: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case preferenceSetRequest(Knock.PreferenceSetRequest)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set {
    public enum ChannelData: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case inlineChannelDataRequest([String: KnockContracts.API.V1.Tenants.Request.Set.ChannelData.InlineChannelDataRequest])
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Tenants.Request.Set {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var branding: KnockContracts.API.V1.Tenants.Request.Set.Settings.Branding?
        public var preferenceSet: KnockContracts.API.V1.Tenants.Request.Set.Settings.PreferenceSet?

        public init(branding: KnockContracts.API.V1.Tenants.Request.Set.Settings.Branding? = nil, preferenceSet: KnockContracts.API.V1.Tenants.Request.Set.Settings.PreferenceSet? = nil) {
            self.branding = branding
            self.preferenceSet = preferenceSet
        }
    }
}
