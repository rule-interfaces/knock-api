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

extension KnockManagementContracts1.V1.MessageTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discard: Discard.Interface, Sendable {
        public protocol Interface {
            func replace(
                messageTypeKey: String,
                _ query: KnockManagementContracts1.V1.MessageTypes.Discard.Request.ReplaceQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Discard.Reply.Replace
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Discard: HTTP.Interface {}

extension KnockManagementContracts1.V1.MessageTypes.Discard.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/message_types"
        \.messageTypeKey
        "discard"
        HTTP.Query.form(KnockManagementContracts1.V1.MessageTypes.Discard.Request.ReplaceQuery.self)
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Discard {
    public enum Request {}
}

extension KnockManagementContracts1.V1.MessageTypes.Discard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Discard {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.MessageTypes.Discard.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var messageType: Knock.Management.MessageType

        public init(messageType: Knock.Management.MessageType) {
            self.messageType = messageType
        }
    }
}
