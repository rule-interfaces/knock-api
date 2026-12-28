public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscordChannelData: Hashable, Sendable, JSON.Coded {
        public var connections: [Knock.DiscordChannelData.Connections]

        public init(connections: [Knock.DiscordChannelData.Connections]) {
            self.connections = connections
        }
    }
}

extension Knock.DiscordChannelData.Connections {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["channel_id"]) { return .discordChannelConnection(try Knock.DiscordChannelConnection.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["incoming_webhook"]) { return .discordIncomingWebhookConnection(try Knock.DiscordIncomingWebhookConnection.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .discordChannelConnection(let value): try Knock.DiscordChannelConnection.coder.json(value)
                case .discordIncomingWebhookConnection(let value): try Knock.DiscordIncomingWebhookConnection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.DiscordChannelData {
    public enum Connections: Hashable, Sendable, JSON.Coded {
        indirect case discordChannelConnection(Knock.DiscordChannelConnection)
        indirect case discordIncomingWebhookConnection(Knock.DiscordIncomingWebhookConnection)
        case other(JSON)
    }
}
