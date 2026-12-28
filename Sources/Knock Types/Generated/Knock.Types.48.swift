public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackAuthCheckResponse: Hashable, Sendable, JSON.Coded {
        public var connection: Knock.SlackAuthCheckResponse.Connection

        public init(connection: Knock.SlackAuthCheckResponse.Connection) {
            self.connection = connection
        }
    }
}

extension Knock.SlackAuthCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var ok: Bool
        public var reason: String?

        public init(ok: Bool, reason: String? = nil) {
            self.ok = ok
            self.reason = reason
        }
    }
}
