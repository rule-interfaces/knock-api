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
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(messageId: String, _ query: KnockContracts.API.V1.Messages.Events.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListMessageEventsResponse
        }
    }
}

extension KnockContracts.API.V1.Messages.Events: HTTP.Interface {}

extension KnockContracts.API.V1.Messages.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/messages"
        \.messageId
        "events"
        HTTP.Query.form(KnockContracts.API.V1.Messages.Events.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Messages.Events {
    public enum Request {}
}

extension KnockContracts.API.V1.Messages.Events.Request {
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
