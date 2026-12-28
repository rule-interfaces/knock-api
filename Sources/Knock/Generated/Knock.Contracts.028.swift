public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Integrations.Hightouch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmbeddedDestination: EmbeddedDestination.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Request.Create
            ) async throws(Knock.Failure) -> KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Reply.Create
        }
    }
}

extension KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination: HTTP.Interface {}

extension KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/integrations/hightouch/embedded-destination"
        HTTP.Body.json(KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Request.Create.self)
    }
}

extension KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination {
    public enum Request {}
}

extension KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var jsonrpc: String
        public var method: String
        public var params: JSON?

        public init(id: String, jsonrpc: String, method: String, params: JSON? = nil) {
            self.id = id
            self.jsonrpc = jsonrpc
            self.method = method
            self.params = params
        }
    }
}

extension KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination {
    public enum Reply {}
}

extension KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var result: JSON?

        public init(id: String? = nil, result: JSON? = nil) {
            self.id = id
            self.result = result
        }
    }
}
