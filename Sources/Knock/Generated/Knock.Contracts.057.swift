public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Knock_Types

extension KnockContracts.API.V1.Messages.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func list(_ query: KnockContracts.API.V1.Messages.Batch.Content.Request.ListQuery) async throws(Knock.Failure) -> [Knock.MessageContents]
        }
    }
}

extension KnockContracts.API.V1.Messages.Batch.Content: HTTP.Interface {}

extension KnockContracts.API.V1.Messages.Batch.Content.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/messages/batch/content"
        HTTP.Query.form(KnockContracts.API.V1.Messages.Batch.Content.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Messages.Batch.Content {
    public enum Request {}
}

extension KnockContracts.API.V1.Messages.Batch.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var messageIds: [String]

        public init(messageIds: [String]) {
            self.messageIds = messageIds
        }
    }
}
