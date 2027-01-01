public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushChannelSettings: Hashable, Sendable, JSON.Coded {
        public var jsonOverrides: String?
        public var tokenDeregistration: Bool?

        public init(jsonOverrides: String? = nil, tokenDeregistration: Bool? = nil) {
            self.jsonOverrides = jsonOverrides
            self.tokenDeregistration = tokenDeregistration
        }
    }
}
