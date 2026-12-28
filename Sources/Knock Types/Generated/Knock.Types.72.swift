public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineIdentifyObjectRequest: Hashable, Sendable, JSON.Coded {
        public var collection: String
        public var id: String
        public var channelData: Knock.InlineIdentifyObjectRequest.ChannelData?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var preferences: Knock.InlineIdentifyObjectRequest.Preferences?
        @Rest
        public var additional: [String: JSON]

        public init(
            collection: String,
            id: String,
            channelData: Knock.InlineIdentifyObjectRequest.ChannelData? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            preferences: Knock.InlineIdentifyObjectRequest.Preferences? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.collection = collection
            self.id = id
            self.channelData = channelData
            self.createdAt = createdAt
            self.name = name
            self.preferences = preferences
            self.additional = additional
        }
    }
}

extension Knock.InlineIdentifyObjectRequest.ChannelData.InlineChannelDataRequest {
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

extension Knock.InlineIdentifyObjectRequest.ChannelData {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .inlineChannelDataRequest(try JSON.Dictionary(Knock.InlineIdentifyObjectRequest.ChannelData.InlineChannelDataRequest.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlineChannelDataRequest(let value): try JSON.Dictionary(Knock.InlineIdentifyObjectRequest.ChannelData.InlineChannelDataRequest.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.InlineIdentifyObjectRequest.ChannelData {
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

extension Knock.InlineIdentifyObjectRequest.Preferences {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .inlinePreferenceSetRequest(try JSON.Dictionary(Knock.PreferenceSetRequest.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlinePreferenceSetRequest(let value): try JSON.Dictionary(Knock.PreferenceSetRequest.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.InlineIdentifyObjectRequest {
    public enum ChannelData: Hashable, Sendable, JSON.Coded {
        indirect case inlineChannelDataRequest([String: Knock.InlineIdentifyObjectRequest.ChannelData.InlineChannelDataRequest])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.InlineIdentifyObjectRequest {
    public enum Preferences: Hashable, Sendable, JSON.Coded {
        indirect case inlinePreferenceSetRequest([String: Knock.PreferenceSetRequest])
        indirect case any(JSON)
        case other(JSON)
    }
}
