public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Knock_Types

extension KnockContracts.API.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feeds: Feeds.Interface, Sendable {
        public protocol Interface {
            var settings: KnockContracts.API.V1.Users.Feeds.Settings { get }
            func list(
                userId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: KnockContracts.API.V1.Users.Feeds.Request.ListQuery
            ) async throws(Knock.Failure) -> Knock.UserInAppFeedResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Feeds: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Feeds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(KnockContracts.API.V1.Users.Feeds.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Users.Feeds {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Feeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Status?
        public var source: String?
        public var tenant: String?
        public var hasTenant: Bool?
        public var workflowCategories: [String]?
        public var archived: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Archived?
        public var triggerData: String?
        public var locale: String?
        public var exclude: String?
        public var mode: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Mode?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?
        @Named("inserted_at.gt")
        public var insertedAtGt: String?
        @Named("inserted_at.gte")
        public var insertedAtGte: String?
        @Named("inserted_at.lt")
        public var insertedAtLt: String?
        @Named("inserted_at.lte")
        public var insertedAtLte: String?

        public init(
            status: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Status? = nil,
            source: String? = nil,
            tenant: String? = nil,
            hasTenant: Bool? = nil,
            workflowCategories: [String]? = nil,
            archived: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Archived? = nil,
            triggerData: String? = nil,
            locale: String? = nil,
            exclude: String? = nil,
            mode: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Mode? = nil,
            after: String? = nil,
            before: String? = nil,
            pageSize: Int64? = nil,
            insertedAtGt: String? = nil,
            insertedAtGte: String? = nil,
            insertedAtLt: String? = nil,
            insertedAtLte: String? = nil
        ) {
            self.status = status
            self.source = source
            self.tenant = tenant
            self.hasTenant = hasTenant
            self.workflowCategories = workflowCategories
            self.archived = archived
            self.triggerData = triggerData
            self.locale = locale
            self.exclude = exclude
            self.mode = mode
            self.after = after
            self.before = before
            self.pageSize = pageSize
            self.insertedAtGt = insertedAtGt
            self.insertedAtGte = insertedAtGte
            self.insertedAtLt = insertedAtLt
            self.insertedAtLte = insertedAtLte
        }
    }
}

extension KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Archived {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Users.Feeds.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unread
        case read
        case unseen
        case seen
        case all
    }
}

extension KnockContracts.API.V1.Users.Feeds.Request.ListQuery {
    public enum Archived: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclude
        case include
        case only
    }
}

extension KnockContracts.API.V1.Users.Feeds.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case compact
        case rich
    }
}
