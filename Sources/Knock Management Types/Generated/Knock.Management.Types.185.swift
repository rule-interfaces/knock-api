public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerParameters: Hashable, Sendable, JSON.Coded {
        public var actor: String?
        public var cancellationKey: String?
        public var data: String?
        public var recipients: String?
        public var tenant: String?

        public init(actor: String? = nil, cancellationKey: String? = nil, data: String? = nil, recipients: String? = nil, tenant: String? = nil) {
            self.actor = actor
            self.cancellationKey = cancellationKey
            self.data = data
            self.recipients = recipients
            self.tenant = tenant
        }
    }
}
