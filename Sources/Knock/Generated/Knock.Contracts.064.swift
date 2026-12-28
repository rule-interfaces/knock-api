public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeliveryLogs: DeliveryLogs.Interface, Sendable {
        public protocol Interface {
            func list(messageId: String, _ query: KnockContracts.API.V1.Messages.DeliveryLogs.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListMessageDeliveryLogsResponse
        }
    }
}

extension KnockContracts.API.V1.Messages.DeliveryLogs: HTTP.Interface {}

extension KnockContracts.API.V1.Messages.DeliveryLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/messages"
        \.messageId
        "delivery_logs"
        HTTP.Query.form(KnockContracts.API.V1.Messages.DeliveryLogs.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Messages.DeliveryLogs {
    public enum Request {}
}

extension KnockContracts.API.V1.Messages.DeliveryLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}
