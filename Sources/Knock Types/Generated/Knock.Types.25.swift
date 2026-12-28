public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackChannelData: Hashable, Sendable, JSON.Coded {
        public var connections: [Knock.SlackChannelData.Connections]
        public var token: Knock.SlackChannelData.Token?

        public init(connections: [Knock.SlackChannelData.Connections], token: Knock.SlackChannelData.Token? = nil) {
            self.connections = connections
            self.token = token
        }
    }
}

extension Knock.SlackChannelData.Connections {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["incoming_webhook"]) { return .slackIncomingWebhookConnection(try Knock.SlackIncomingWebhookConnection.coder.parse(json: json)) }
                if json.isObject { return .slackTokenConnection(try Knock.SlackTokenConnection.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .slackTokenConnection(let value): try Knock.SlackTokenConnection.coder.json(value)
                case .slackIncomingWebhookConnection(let value): try Knock.SlackIncomingWebhookConnection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.SlackChannelData {
    public enum Connections: Hashable, Sendable, JSON.Coded {
        indirect case slackTokenConnection(Knock.SlackTokenConnection)
        indirect case slackIncomingWebhookConnection(Knock.SlackIncomingWebhookConnection)
        case other(JSON)
    }
}

extension Knock.SlackChannelData {
    @Coded(keys: .snake)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?

        public init(accessToken: String? = nil) {
            self.accessToken = accessToken
        }
    }
}
