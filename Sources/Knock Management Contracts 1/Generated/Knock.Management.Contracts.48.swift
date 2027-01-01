public import Coder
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var uploads: KnockManagementContracts1.V1.Assets.Uploads { get }
            func archive(assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Assets.Reply.Archive
            func list(_ query: KnockManagementContracts1.V1.Assets.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Assets.Reply.List
            func create(_ request: KnockManagementContracts1.V1.Assets.Request.Create) async throws(Knock.Management.Failure) -> Knock.Management.Asset
        }
    }
}

extension KnockManagementContracts1.V1.Assets: HTTP.Interface {}

extension KnockManagementContracts1.V1.Assets.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/assets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension KnockManagementContracts1.V1.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/assets"
        HTTP.Query.form(KnockManagementContracts1.V1.Assets.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/assets"
        HTTP.Body.json(KnockManagementContracts1.V1.Assets.Request.Create.self)
    }
}

extension KnockManagementContracts1.V1.Assets {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts1.V1.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filename: String
        public var key: String

        public init(filename: String, key: String) {
            self.filename = filename
            self.key = key
        }
    }
}

extension KnockManagementContracts1.V1.Assets {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Assets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.Assets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Asset]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Asset], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
