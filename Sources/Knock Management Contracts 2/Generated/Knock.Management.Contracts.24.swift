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

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            var discard: KnockManagementContracts2.V1.Translations.Discard { get }
            var unarchive: KnockManagementContracts2.V1.Translations.Unarchive { get }
            var validate: KnockManagementContracts2.V1.Translations.Validate { get }
            func list(_ query: KnockManagementContracts2.V1.Translations.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.List
            func get(
                localeCode: String,
                _ query: KnockManagementContracts2.V1.Translations.Request.GetQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.Get
            func upsert(
                localeCode: String,
                _ query: KnockManagementContracts2.V1.Translations.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.Translations.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.Upsert
            func archive(
                localeCode: String,
                _ query: KnockManagementContracts2.V1.Translations.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.Archive
        }
    }
}

extension KnockManagementContracts2.V1.Translations: HTTP.Interface {}

extension KnockManagementContracts2.V1.Translations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/translations"
        HTTP.Query.form(KnockManagementContracts2.V1.Translations.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Translations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/translations"
        \.localeCode
        HTTP.Query.form(KnockManagementContracts2.V1.Translations.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Translations.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/translations"
        \.localeCode
        HTTP.Query.form(KnockManagementContracts2.V1.Translations.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Translations.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.Translations.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/translations"
        \.localeCode
        HTTP.Query.form(KnockManagementContracts2.V1.Translations.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts2.V1.Translations {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Translations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var localeCode: String?
        public var namespace: String?
        public var tenant: String?
        public var format: KnockManagementContracts2.V1.Translations.Request.ListQuery.Format?
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(
            localeCode: String? = nil,
            namespace: String? = nil,
            tenant: String? = nil,
            format: KnockManagementContracts2.V1.Translations.Request.ListQuery.Format? = nil,
            environment: String? = nil,
            branch: String? = nil,
            annotate: Bool? = nil,
            hideUncommittedChanges: Bool? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil
        ) {
            self.localeCode = localeCode
            self.namespace = namespace
            self.tenant = tenant
            self.format = format
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var format: KnockManagementContracts2.V1.Translations.Request.GetQuery.Format?
        public var namespace: String?
        public var tenant: String?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            format: KnockManagementContracts2.V1.Translations.Request.GetQuery.Format? = nil,
            namespace: String? = nil,
            tenant: String? = nil,
            annotate: Bool? = nil,
            hideUncommittedChanges: Bool? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.format = format
            self.namespace = namespace
            self.tenant = tenant
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var namespace: String
        public var environment: String?
        public var branch: String?
        public var tenant: String?
        public var format: KnockManagementContracts2.V1.Translations.Request.UpsertQuery.Format?
        public var annotate: Bool?
        public var force: Bool?
        public var commit: Bool?
        public var commitMessage: String?
        public var allowEmpty: Bool?

        public init(
            namespace: String,
            environment: String? = nil,
            branch: String? = nil,
            tenant: String? = nil,
            format: KnockManagementContracts2.V1.Translations.Request.UpsertQuery.Format? = nil,
            annotate: Bool? = nil,
            force: Bool? = nil,
            commit: Bool? = nil,
            commitMessage: String? = nil,
            allowEmpty: Bool? = nil
        ) {
            self.namespace = namespace
            self.environment = environment
            self.branch = branch
            self.tenant = tenant
            self.format = format
            self.annotate = annotate
            self.force = force
            self.commit = commit
            self.commitMessage = commitMessage
            self.allowEmpty = allowEmpty
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var translation: Knock.Management.TranslationRequest

        public init(translation: Knock.Management.TranslationRequest) {
            self.translation = translation
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var namespace: String?
        public var tenant: String?

        public init(environment: String? = nil, namespace: String? = nil, tenant: String? = nil) {
            self.environment = environment
            self.namespace = namespace
            self.tenant = tenant
        }
    }
}

extension KnockManagementContracts2.V1.Translations {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Translations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Translation]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Translation], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var translation: Knock.Management.Translation

        public init(translation: Knock.Management.Translation) {
            self.translation = translation
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var translation: Knock.Management.Translation

        public init(translation: Knock.Management.Translation) {
            self.translation = translation
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Request.ListQuery.Format {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Translations.Request.ListQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case po
    }
}

extension KnockManagementContracts2.V1.Translations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Translations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case po
    }
}

extension KnockManagementContracts2.V1.Translations.Request.UpsertQuery.Format {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Translations.Request.UpsertQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case po
    }
}
