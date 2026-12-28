public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelData: ChannelData.Interface, Sendable {
        public protocol Interface {
            func get(collection: String, objectId: String, channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Knock.Failure) -> Knock.ChannelData
            func set(
                collection: String,
                objectId: String,
                channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: KnockContracts.API.V1.Objects.ChannelData.Request.Set
            ) async throws(Knock.Failure) -> Knock.ChannelData
            func unset(collection: String, objectId: String, channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Objects.ChannelData: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.ChannelData.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        \.collection
        \.objectId
        "channel_data"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension KnockContracts.API.V1.Objects.ChannelData.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        \.collection
        \.objectId
        "channel_data"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(KnockContracts.API.V1.Objects.ChannelData.Request.Set.self)
    }
}

extension KnockContracts.API.V1.Objects.ChannelData.Unset: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        \.collection
        \.objectId
        "channel_data"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension KnockContracts.API.V1.Objects.ChannelData {
    public enum Request {}
}

extension KnockContracts.API.V1.Objects.ChannelData.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var data: KnockContracts.API.V1.Objects.ChannelData.Request.Set.Data

        public init(data: KnockContracts.API.V1.Objects.ChannelData.Request.Set.Data) {
            self.data = data
        }
    }
}

extension KnockContracts.API.V1.Objects.ChannelData.Request.Set.Data {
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

extension KnockContracts.API.V1.Objects.ChannelData.Request.Set {
    public enum Data: Hashable, Sendable, JSON.Coded {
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
