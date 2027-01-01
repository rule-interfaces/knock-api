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
    public struct Unarchive: Unarchive.Interface, Sendable {
        public protocol Interface {
            func replace(
                messageTypeKey: String,
                _ query: KnockManagementContracts1.V1.MessageTypes.Unarchive.Request.ReplaceQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Unarchive.Reply.Replace
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Unarchive: HTTP.Interface {}

extension KnockManagementContracts1.V1.MessageTypes.Unarchive.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/message_types"
        \.messageTypeKey
        "unarchive"
        HTTP.Query.form(KnockManagementContracts1.V1.MessageTypes.Unarchive.Request.ReplaceQuery.self)
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Unarchive {
    public enum Request {}
}

extension KnockManagementContracts1.V1.MessageTypes.Unarchive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Unarchive {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.MessageTypes.Unarchive.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var messageType: Knock.Management.MessageType

        public init(messageType: Knock.Management.MessageType) {
            self.messageType = messageType
        }
    }
}
