public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(key: String, _ query: KnockManagementContracts1.V1.Sources.Logs.Request.ListQuery) async throws(Knock.Management.Failure) -> Knock.Management.SourceLogsResponse
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Logs: HTTP.Interface {}

extension KnockManagementContracts1.V1.Sources.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        \.key
        "logs"
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Logs.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Logs {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Sources.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var date: String?
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var event: String?
        public var id: String?
        public var include: [String]?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(
            environment: String? = nil,
            date: String? = nil,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            event: String? = nil,
            id: String? = nil,
            include: [String]? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil
        ) {
            self.environment = environment
            self.date = date
            self.startingAt = startingAt
            self.endingAt = endingAt
            self.event = event
            self.id = id
            self.include = include
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}
