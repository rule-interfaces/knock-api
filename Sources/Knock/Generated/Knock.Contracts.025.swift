public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var guides: KnockContracts.API.V1.Users.Guides { get }
            var subscriptions: KnockContracts.API.V1.Users.Subscriptions { get }
            var preferences: KnockContracts.API.V1.Users.Preferences { get }
            var messages: KnockContracts.API.V1.Users.Messages { get }
            var schedules: KnockContracts.API.V1.Users.Schedules { get }
            var feeds: KnockContracts.API.V1.Users.Feeds { get }
            var bulk: KnockContracts.API.V1.Users.Bulk { get }
            var preferenceCenter: KnockContracts.API.V1.Users.PreferenceCenter { get }
            var channelData: KnockContracts.API.V1.Users.ChannelData { get }
            func merge(userId: String, _ request: KnockContracts.API.V1.Users.Request.Merge) async throws(Knock.Failure) -> Knock.User
            func list(_ query: KnockContracts.API.V1.Users.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListUsersResponse
            func get(userId: String) async throws(Knock.Failure) -> Knock.User
            func identify(userId: String, _ request: KnockContracts.API.V1.Users.Request.Identify) async throws(Knock.Failure) -> Knock.User
            func delete(userId: String) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Users: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "merge"
        HTTP.Body.json(KnockContracts.API.V1.Users.Request.Merge.self)
    }
}

extension KnockContracts.API.V1.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        HTTP.Query.form(KnockContracts.API.V1.Users.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
    }
}

extension KnockContracts.API.V1.Users.Identify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        HTTP.Body.json(KnockContracts.API.V1.Users.Request.Identify.self)
    }
}

extension KnockContracts.API.V1.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
    }
}

extension KnockContracts.API.V1.Users {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var fromUserId: String

        public init(fromUserId: String) {
            self.fromUserId = fromUserId
        }
    }
}

extension KnockContracts.API.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?
        public var order: KnockContracts.API.V1.Users.Request.ListQuery.Order?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(include: [String]? = nil, order: KnockContracts.API.V1.Users.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.include = include
            self.order = order
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}

extension KnockContracts.API.V1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identify: Hashable, Sendable, JSON.Coded {
        public var avatar: String?
        public var channelData: [String: KnockContracts.API.V1.Users.Request.Identify.ChannelData]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var locale: String?
        public var name: String?
        public var phoneNumber: String?
        public var preferences: [String: Knock.PreferenceSetRequest]?
        public var timezone: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            avatar: String? = nil,
            channelData: [String: KnockContracts.API.V1.Users.Request.Identify.ChannelData]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            locale: String? = nil,
            name: String? = nil,
            phoneNumber: String? = nil,
            preferences: [String: Knock.PreferenceSetRequest]? = nil,
            timezone: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.avatar = avatar
            self.channelData = channelData
            self.createdAt = createdAt
            self.email = email
            self.locale = locale
            self.name = name
            self.phoneNumber = phoneNumber
            self.preferences = preferences
            self.timezone = timezone
            self.additional = additional
        }
    }
}

extension KnockContracts.API.V1.Users.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Users.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension KnockContracts.API.V1.Users.Request.Identify.ChannelData {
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

extension KnockContracts.API.V1.Users.Request.Identify {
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
