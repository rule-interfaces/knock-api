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

extension KnockManagementContracts1.V1.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                workflowKey: String,
                _ query: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.RunWorkflowResponse
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Run: HTTP.Interface {}

extension KnockManagementContracts1.V1.Workflows.Run.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/workflows"
        \.workflowKey
        "run"
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.Workflows.Run {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Workflows.Run.RequestValues {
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

extension KnockManagementContracts1.V1.Workflows.Run.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var recipients: [KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Recipients]
        public var actor: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Actor?
        public var cancellationKey: String?
        public var data: JSON?
        public var stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var stepRef: String?
        public var tenant: String?

        public init(
            recipients: [KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Recipients],
            actor: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Actor? = nil,
            cancellationKey: String? = nil,
            data: JSON? = nil,
            stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            stepRef: String? = nil,
            tenant: String? = nil
        ) {
            self.recipients = recipients
            self.actor = actor
            self.cancellationKey = cancellationKey
            self.data = data
            self.stepId = stepId
            self.stepRef = stepRef
            self.tenant = tenant
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Actor {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["id"]) { return .inlineIdentifyUserRequest(try Knock.Management.InlineIdentifyUserRequest.coder.parse(json: json)) }
                if json.isObject { return .recipientReference(try Knock.Management.RecipientReference.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientReference(let value): try Knock.Management.RecipientReference.coder.json(value)
                case .inlineIdentifyUserRequest(let value): try Knock.Management.InlineIdentifyUserRequest.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Recipients {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["id"]) { return .inlineIdentifyUserRequest(try Knock.Management.InlineIdentifyUserRequest.coder.parse(json: json)) }
                if json.isObject { return .recipientReference(try Knock.Management.RecipientReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientReference(let value): try Knock.Management.RecipientReference.coder.json(value)
                case .inlineIdentifyUserRequest(let value): try Knock.Management.InlineIdentifyUserRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.Management.RecipientReference)
        indirect case inlineIdentifyUserRequest(Knock.Management.InlineIdentifyUserRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction {
    public enum Recipients: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.Management.RecipientReference)
        indirect case inlineIdentifyUserRequest(Knock.Management.InlineIdentifyUserRequest)
        case other(JSON)
    }
}
