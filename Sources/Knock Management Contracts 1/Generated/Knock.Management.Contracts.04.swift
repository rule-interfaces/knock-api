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

extension KnockManagementContracts1.V1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                broadcastKey: String,
                _ query: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.BroadcastRunResponse
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Run: HTTP.Interface {}

extension KnockManagementContracts1.V1.Broadcasts.Run.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/broadcasts"
        \.broadcastKey
        "run"
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Run {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Broadcasts.Run.RequestValues {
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

extension KnockManagementContracts1.V1.Broadcasts.Run.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var recipient: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Recipient
        public var settings: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Settings?
        public var stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var stepRef: String?
        public var tenant: String?

        public init(
            recipient: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Recipient,
            settings: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Settings? = nil,
            stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            stepRef: String? = nil,
            tenant: String? = nil
        ) {
            self.recipient = recipient
            self.settings = settings
            self.stepId = stepId
            self.stepRef = stepRef
            self.tenant = tenant
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var sandboxMode: Bool?
        public var skipDelay: Bool?

        public init(sandboxMode: Bool? = nil, skipDelay: Bool? = nil) {
            self.sandboxMode = sandboxMode
            self.skipDelay = skipDelay
        }
    }
}
