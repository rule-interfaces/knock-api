import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake)
    public struct TeamsForMsTeamsProviderResponse: Hashable, Sendable, JSON.Coded {
        public var msTeamsTeams: [Knock.TeamsForMsTeamsProviderResponse.MsTeamsTeams]
        public var skipToken: String?

        public init(msTeamsTeams: [Knock.TeamsForMsTeamsProviderResponse.MsTeamsTeams], skipToken: String? = nil) {
            self.msTeamsTeams = msTeamsTeams
            self.skipToken = skipToken
        }
    }
}

extension Knock.TeamsForMsTeamsProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsTeamsTeams: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var description: String?

        public init(displayName: String, id: String, description: String? = nil) {
            self.displayName = displayName
            self.id = id
            self.description = description
        }
    }
}
