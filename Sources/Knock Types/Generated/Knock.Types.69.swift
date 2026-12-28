public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsTeamsIncomingWebhookConnection: Hashable, Sendable, JSON.Coded {
        public var incomingWebhook: Knock.MsTeamsIncomingWebhookConnection.IncomingWebhook
        public var knockTenantId: String?

        public init(incomingWebhook: Knock.MsTeamsIncomingWebhookConnection.IncomingWebhook, knockTenantId: String? = nil) {
            self.incomingWebhook = incomingWebhook
            self.knockTenantId = knockTenantId
        }
    }
}

extension Knock.MsTeamsIncomingWebhookConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingWebhook: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
