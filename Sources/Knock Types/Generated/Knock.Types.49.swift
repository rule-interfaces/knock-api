public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake)
    public struct ChannelsForSlackProviderResponse: Hashable, Sendable, JSON.Coded {
        public var slackChannels: [Knock.ChannelsForSlackProviderResponse.SlackChannels]
        public var nextCursor: String?

        public init(slackChannels: [Knock.ChannelsForSlackProviderResponse.SlackChannels], nextCursor: String? = nil) {
            self.slackChannels = slackChannels
            self.nextCursor = nextCursor
        }
    }
}

extension Knock.ChannelsForSlackProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackChannels: Hashable, Sendable, JSON.Coded {
        public var contextTeamId: String
        public var id: String
        public var isIm: Bool
        public var isPrivate: Bool
        public var name: String

        public init(contextTeamId: String, id: String, isIm: Bool, isPrivate: Bool, name: String) {
            self.contextTeamId = contextTeamId
            self.id = id
            self.isIm = isIm
            self.isPrivate = isPrivate
            self.name = name
        }
    }
}
