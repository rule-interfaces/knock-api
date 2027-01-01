public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var status: KnockManagementContracts1.V1.Sources.Status { get }
            var events: KnockManagementContracts1.V1.Sources.Events { get }
            var logs: KnockManagementContracts1.V1.Sources.Logs { get }
            func list(_ query: KnockManagementContracts1.V1.Sources.Request.ListQuery) async throws(Knock.Management.Failure) -> Knock.Management.SourcesResponse
            func rehearse(
                key: String,
                _ query: KnockManagementContracts1.V1.Sources.Request.RehearseQuery,
                _ request: KnockManagementContracts1.V1.Sources.Request.Rehearse
            ) async throws(Knock.Management.Failure) -> Knock.Management.SourceRehearseResponse
            func get(key: String, _ query: KnockManagementContracts1.V1.Sources.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Source
            func upsert(
                key: String,
                _ query: KnockManagementContracts1.V1.Sources.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.Sources.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Sources.Reply.Upsert
            func delete(key: String, _ query: KnockManagementContracts1.V1.Sources.Request.DeleteQuery) async throws(Knock.Management.Failure)
        }
    }
}

extension KnockManagementContracts1.V1.Sources: HTTP.Interface {}

extension KnockManagementContracts1.V1.Sources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Rehearse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sources"
        \.key
        "rehearse"
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Request.RehearseQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Sources.Request.Rehearse.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        \.key
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/sources"
        \.key
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Sources.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/sources"
        \.key
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Request.DeleteQuery.self)
    }
}

extension KnockManagementContracts1.V1.Sources {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var include: [String]?
        public var annotate: Bool?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(environment: String? = nil, include: [String]? = nil, annotate: Bool? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.environment = environment
            self.include = include
            self.annotate = annotate
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RehearseQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rehearse: Hashable, Sendable, JSON.Coded {
        public var payload: JSON

        public init(payload: JSON) {
            self.payload = payload
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var annotate: Bool?

        public init(environment: String? = nil, annotate: Bool? = nil) {
            self.environment = environment
            self.annotate = annotate
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var annotate: Bool?

        public init(environment: String? = nil, annotate: Bool? = nil) {
            self.environment = environment
            self.annotate = annotate
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var source: Knock.Management.SourceRequest

        public init(source: Knock.Management.SourceRequest) {
            self.source = source
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Sources {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var source: Knock.Management.Source

        public init(source: Knock.Management.Source) {
            self.source = source
        }
    }
}
