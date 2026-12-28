public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(messageId: String) async throws(Knock.Failure) -> Knock.MessageContents
        }
    }
}

extension KnockContracts.API.V1.Messages.Content: HTTP.Interface {}

extension KnockContracts.API.V1.Messages.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/messages/batch/content")
        "v1/messages"
        \.messageId
        "content"
    }
}
