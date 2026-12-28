import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelsForMsTeamsProviderResponse: Hashable, Sendable, JSON.Coded {
        public var msTeamsChannels: [Knock.ChannelsForMsTeamsProviderResponse.MsTeamsChannels]

        public init(msTeamsChannels: [Knock.ChannelsForMsTeamsProviderResponse.MsTeamsChannels]) {
            self.msTeamsChannels = msTeamsChannels
        }
    }
}

extension Knock.ChannelsForMsTeamsProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsTeamsChannels: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        @Named("createdDateTime")
        public var createdDateTime: String?
        public var description: String?
        @Named("isArchived")
        public var isArchived: Bool?
        @Named("membershipType")
        public var membershipType: String?

        public init(displayName: String, id: String, createdDateTime: String? = nil, description: String? = nil, isArchived: Bool? = nil, membershipType: String? = nil) {
            self.displayName = displayName
            self.id = id
            self.createdDateTime = createdDateTime
            self.description = description
            self.isArchived = isArchived
            self.membershipType = membershipType
        }
    }
}
