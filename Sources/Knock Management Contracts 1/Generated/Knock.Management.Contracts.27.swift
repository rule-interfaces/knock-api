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

extension KnockManagementContracts1.V1.EmailLayouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewEmailLayoutResponse
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Preview: HTTP.Interface {}

extension KnockManagementContracts1.V1.EmailLayouts.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/email_layouts/preview"
        HTTP.Query.form(KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Preview {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var emailLayout: Knock.Management.EmailLayoutRequest
        public var recipient: Knock.Management.RecipientReference
        public var actor: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Actor?
        public var data: JSON?
        public var tenant: String?
        public var workflow: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Workflow?

        public init(
            emailLayout: Knock.Management.EmailLayoutRequest,
            recipient: Knock.Management.RecipientReference,
            actor: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Actor? = nil,
            data: JSON? = nil,
            tenant: String? = nil,
            workflow: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Workflow? = nil
        ) {
            self.emailLayout = emailLayout
            self.recipient = recipient
            self.actor = actor
            self.data = data
            self.tenant = tenant
            self.workflow = workflow
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Actor {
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

extension KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.Management.RecipientReference)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var categories: [String]?

        public init(key: String, categories: [String]? = nil) {
            self.key = key
            self.categories = categories
        }
    }
}
