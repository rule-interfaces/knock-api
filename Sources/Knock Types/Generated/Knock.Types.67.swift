public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackIncomingWebhookConnection: Hashable, Sendable, JSON.Coded {
        public var incomingWebhook: Knock.SlackIncomingWebhookConnection.IncomingWebhook
        public var knockTenantId: String?

        public init(incomingWebhook: Knock.SlackIncomingWebhookConnection.IncomingWebhook, knockTenantId: String? = nil) {
            self.incomingWebhook = incomingWebhook
            self.knockTenantId = knockTenantId
        }
    }
}

extension Knock.SlackIncomingWebhookConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingWebhook: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
