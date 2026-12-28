public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelData: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var data: Knock.ChannelData.Data
        public var provider: Knock.ChannelData.Provider?

        public init(typename: String, channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, data: Knock.ChannelData.Data, provider: Knock.ChannelData.Provider? = nil) {
            self.typename = typename
            self.channelId = channelId
            self.data = data
            self.provider = provider
        }
    }
}

extension Knock.ChannelData.Data {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["tokens", "devices"]) { return .pushChannelDataFull(try Knock.PushChannelDataFull.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["target_arns", "devices"]) { return .awssnsPushChannelDataFull(try Knock.AWSSNSPushChannelDataFull.coder.parse(json: json)) }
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
                case .pushChannelDataFull(let value): try Knock.PushChannelDataFull.coder.json(value)
                case .awssnsPushChannelDataFull(let value): try Knock.AWSSNSPushChannelDataFull.coder.json(value)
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

extension Knock.ChannelData.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push_fcm": .pushFcm
            case "push_apns": .pushApns
            case "push_aws_sns": .pushAwsSns
            case "push_expo": .pushExpo
            case "push_one_signal": .pushOneSignal
            case "chat_slack": .chatSlack
            case "chat_ms_teams": .chatMsTeams
            case "chat_discord": .chatDiscord
            case "http_knock_webhook": .httpKnockWebhook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pushFcm: "push_fcm"
        case .pushApns: "push_apns"
        case .pushAwsSns: "push_aws_sns"
        case .pushExpo: "push_expo"
        case .pushOneSignal: "push_one_signal"
        case .chatSlack: "chat_slack"
        case .chatMsTeams: "chat_ms_teams"
        case .chatDiscord: "chat_discord"
        case .httpKnockWebhook: "http_knock_webhook"
        case .other(let value): value
        }
    }
}

extension Knock.ChannelData {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case pushChannelDataFull(Knock.PushChannelDataFull)
        indirect case awssnsPushChannelDataFull(Knock.AWSSNSPushChannelDataFull)
        indirect case oneSignalChannelDataPlayerIdsOnly(Knock.OneSignalChannelDataPlayerIdsOnly)
        indirect case slackChannelData(Knock.SlackChannelData)
        indirect case msTeamsChannelData(Knock.MsTeamsChannelData)
        indirect case discordChannelData(Knock.DiscordChannelData)
        case other(JSON)
    }
}

extension Knock.ChannelData {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pushFcm
        case pushApns
        case pushAwsSns
        case pushExpo
        case pushOneSignal
        case chatSlack
        case chatMsTeams
        case chatDiscord
        case httpKnockWebhook
        case other(String)
    }
}
