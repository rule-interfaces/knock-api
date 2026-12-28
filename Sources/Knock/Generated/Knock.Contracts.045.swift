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
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            var preferences: KnockContracts.API.V1.Objects.Preferences { get }
            var bulk: KnockContracts.API.V1.Objects.Bulk { get }
            var subscriptions: KnockContracts.API.V1.Objects.Subscriptions { get }
            var channelData: KnockContracts.API.V1.Objects.ChannelData { get }
            var messages: KnockContracts.API.V1.Objects.Messages { get }
            var schedules: KnockContracts.API.V1.Objects.Schedules { get }
            func list(collection: String, _ query: KnockContracts.API.V1.Objects.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListObjectsResponse
            func get(collection: String, objectId: String) async throws(Knock.Failure) -> Knock.Object
            func set(collection: String, objectId: String, _ request: KnockContracts.API.V1.Objects.Request.Set) async throws(Knock.Failure) -> Knock.Object
            func delete(collection: String, objectId: String) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Objects: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        \.collection
        HTTP.Query.form(KnockContracts.API.V1.Objects.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Objects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        \.collection
        \.objectId
    }
}

extension KnockContracts.API.V1.Objects.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        \.collection
        \.objectId
        HTTP.Body.json(KnockContracts.API.V1.Objects.Request.Set.self)
    }
}

extension KnockContracts.API.V1.Objects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        \.collection
        \.objectId
    }
}

extension KnockContracts.API.V1.Objects {
    public enum Request {}
}

extension KnockContracts.API.V1.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var pageSize: Int64?
        public var include: [String]?

        public init(after: String? = nil, before: String? = nil, pageSize: Int64? = nil, include: [String]? = nil) {
            self.after = after
            self.before = before
            self.pageSize = pageSize
            self.include = include
        }
    }
}

extension KnockContracts.API.V1.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var channelData: [String: KnockContracts.API.V1.Objects.Request.Set.ChannelData]?
        public var locale: String?
        public var name: String?
        public var preferences: [String: Knock.PreferenceSetRequest]?
        public var timezone: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            channelData: [String: KnockContracts.API.V1.Objects.Request.Set.ChannelData]? = nil,
            locale: String? = nil,
            name: String? = nil,
            preferences: [String: Knock.PreferenceSetRequest]? = nil,
            timezone: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.channelData = channelData
            self.locale = locale
            self.name = name
            self.preferences = preferences
            self.timezone = timezone
            self.additional = additional
        }
    }
}

extension KnockContracts.API.V1.Objects.Request.Set.ChannelData {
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

extension KnockContracts.API.V1.Objects.Request.Set {
    public enum ChannelData: Hashable, Sendable, JSON.Coded {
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
