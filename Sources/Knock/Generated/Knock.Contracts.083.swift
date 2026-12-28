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
public import Knock_Types

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WorkflowRecipientRuns: WorkflowRecipientRuns.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Knock.Failure) -> Knock.WorkflowRecipientRunDetail
            func list(_ query: KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListWorkflowRecipientRunsResponse
        }
    }
}

extension KnockContracts.API.V1.WorkflowRecipientRuns: HTTP.Interface {}

extension KnockContracts.API.V1.WorkflowRecipientRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workflow_recipient_runs"
        \.id
    }
}

extension KnockContracts.API.V1.WorkflowRecipientRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workflow_recipient_runs"
        HTTP.Query.form(KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.WorkflowRecipientRuns {
    public enum Request {}
}

extension KnockContracts.API.V1.WorkflowRecipientRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var pageSize: Int64?
        public var workflow: String?
        public var status: [KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery.Status]?
        public var tenant: String?
        public var hasErrors: Bool?
        public var recipient: Knock.RecipientReferenceForm?
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            after: String? = nil,
            before: String? = nil,
            pageSize: Int64? = nil,
            workflow: String? = nil,
            status: [KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery.Status]? = nil,
            tenant: String? = nil,
            hasErrors: Bool? = nil,
            recipient: Knock.RecipientReferenceForm? = nil,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.after = after
            self.before = before
            self.pageSize = pageSize
            self.workflow = workflow
            self.status = status
            self.tenant = tenant
            self.hasErrors = hasErrors
            self.recipient = recipient
            self.startingAt = startingAt
            self.endingAt = endingAt
        }
    }
}

extension KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case processing
        case paused
        case completed
        case cancelled
        case exited
    }
}
