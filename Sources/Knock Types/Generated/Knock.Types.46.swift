public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsTeamsAuthCheckResponse: Hashable, Sendable, JSON.Coded {
        public var connection: Knock.MsTeamsAuthCheckResponse.Connection

        public init(connection: Knock.MsTeamsAuthCheckResponse.Connection) {
            self.connection = connection
        }
    }
}

extension Knock.MsTeamsAuthCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var ok: Bool
        public var msTeamsTenantId: String?
        public var reason: String?

        public init(ok: Bool, msTeamsTenantId: String? = nil, reason: String? = nil) {
            self.ok = ok
            self.msTeamsTenantId = msTeamsTenantId
            self.reason = reason
        }
    }
}
