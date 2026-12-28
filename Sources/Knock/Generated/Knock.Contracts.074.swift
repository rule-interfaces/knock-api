import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Providers.Slack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func list(channelId: String, _ query: KnockContracts.API.V1.Providers.Slack.Channels.Request.ListQuery) async throws(Knock.Failure) -> Knock.ChannelsForSlackProviderResponse
        }
    }
}

extension KnockContracts.API.V1.Providers.Slack.Channels: HTTP.Interface {}

extension KnockContracts.API.V1.Providers.Slack.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/providers/slack"
        \.channelId
        "channels"
        HTTP.Query.form(KnockContracts.API.V1.Providers.Slack.Channels.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Providers.Slack.Channels {
    public enum Request {}
}

extension KnockContracts.API.V1.Providers.Slack.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accessTokenObject: String
        @Named("query_options.cursor")
        public var queryOptionsCursor: String?
        @Named("query_options.limit")
        public var queryOptionsLimit: Int64?
        @Named("query_options.exclude_archived")
        public var queryOptionsExcludeArchived: Bool?
        @Named("query_options.types")
        public var queryOptionsTypes: String?
        @Named("query_options.team_id")
        public var queryOptionsTeamId: String?

        public init(
            accessTokenObject: String,
            queryOptionsCursor: String? = nil,
            queryOptionsLimit: Int64? = nil,
            queryOptionsExcludeArchived: Bool? = nil,
            queryOptionsTypes: String? = nil,
            queryOptionsTeamId: String? = nil
        ) {
            self.accessTokenObject = accessTokenObject
            self.queryOptionsCursor = queryOptionsCursor
            self.queryOptionsLimit = queryOptionsLimit
            self.queryOptionsExcludeArchived = queryOptionsExcludeArchived
            self.queryOptionsTypes = queryOptionsTypes
            self.queryOptionsTeamId = queryOptionsTeamId
        }
    }
}
