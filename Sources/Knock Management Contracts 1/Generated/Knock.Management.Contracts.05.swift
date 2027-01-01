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
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                broadcastKey: String,
                _ query: KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Send.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Send: HTTP.Interface {}

extension KnockManagementContracts1.V1.Broadcasts.Send.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/broadcasts"
        \.broadcastKey
        "send"
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Send {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Broadcasts.Send.RequestValues {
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

extension KnockManagementContracts1.V1.Broadcasts.Send.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.sendAt = sendAt
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Send {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Broadcasts.Send.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var broadcast: Knock.Management.Broadcast

        public init(broadcast: Knock.Management.Broadcast) {
            self.broadcast = broadcast
        }
    }
}
