public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookRequest: Hashable, Sendable, JSON.Coded {
        public var eventTypes: [String]
        public var url: String
        public var active: Bool?
        public var description: String?

        public init(eventTypes: [String], url: String, active: Bool? = nil, description: String? = nil) {
            self.eventTypes = eventTypes
            self.url = url
            self.active = active
            self.description = description
        }
    }
}
