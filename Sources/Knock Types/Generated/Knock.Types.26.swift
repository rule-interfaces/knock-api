public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsTeamsChannelData: Hashable, Sendable, JSON.Coded {
        public var connections: [Knock.MsTeamsChannelData.Connections]
        public var msTeamsTenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(connections: [Knock.MsTeamsChannelData.Connections], msTeamsTenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.connections = connections
            self.msTeamsTenantId = msTeamsTenantId
        }
    }
}

extension Knock.MsTeamsChannelData.Connections {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["incoming_webhook"]) { return .msTeamsIncomingWebhookConnection(try Knock.MsTeamsIncomingWebhookConnection.coder.parse(json: json)) }
                if json.isObject { return .msTeamsTokenConnection(try Knock.MsTeamsTokenConnection.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .msTeamsTokenConnection(let value): try Knock.MsTeamsTokenConnection.coder.json(value)
                case .msTeamsIncomingWebhookConnection(let value): try Knock.MsTeamsIncomingWebhookConnection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.MsTeamsChannelData {
    public enum Connections: Hashable, Sendable, JSON.Coded {
        indirect case msTeamsTokenConnection(Knock.MsTeamsTokenConnection)
        indirect case msTeamsIncomingWebhookConnection(Knock.MsTeamsIncomingWebhookConnection)
        case other(JSON)
    }
}
