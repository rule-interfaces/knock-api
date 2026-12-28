public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscordIncomingWebhookConnection: Hashable, Sendable, JSON.Coded {
        public var incomingWebhook: Knock.DiscordIncomingWebhookConnection.IncomingWebhook
        public var knockTenantId: String?

        public init(incomingWebhook: Knock.DiscordIncomingWebhookConnection.IncomingWebhook, knockTenantId: String? = nil) {
            self.incomingWebhook = incomingWebhook
            self.knockTenantId = knockTenantId
        }
    }
}

extension Knock.DiscordIncomingWebhookConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingWebhook: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
