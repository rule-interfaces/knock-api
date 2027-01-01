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

extension KnockManagementContracts1.V1.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            func previewTemplate(
                workflowKey: String,
                stepRef: String,
                _ query: KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplateQuery,
                _ request: KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate
            ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewWorkflowTemplateResponse
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Steps: HTTP.Interface {}

extension KnockManagementContracts1.V1.Workflows.Steps.PreviewTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workflows"
        \.workflowKey
        "steps"
        \.stepRef
        "preview_template"
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplateQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate.self)
    }
}

extension KnockManagementContracts1.V1.Workflows.Steps {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Workflows.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PreviewTemplateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Steps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewTemplate: Hashable, Sendable, JSON.Coded {
        public var recipient: Knock.Management.RecipientReference
        public var actor: KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate.Actor?
        public var data: JSON?
        public var tenant: String?

        public init(
            recipient: Knock.Management.RecipientReference,
            actor: KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate.Actor? = nil,
            data: JSON? = nil,
            tenant: String? = nil
        ) {
            self.recipient = recipient
            self.actor = actor
            self.data = data
            self.tenant = tenant
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate.Actor {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .recipientReference(try Knock.Management.RecipientReference.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientReference(let value): try Knock.Management.RecipientReference.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.Management.RecipientReference)
        indirect case any(JSON)
        case other(JSON)
    }
}
