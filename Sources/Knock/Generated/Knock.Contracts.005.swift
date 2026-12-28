public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Users.Guides.Engagements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(userId: String, _ request: KnockContracts.API.V1.Users.Guides.Engagements.Reset.RequestValues.CallAsFunction) async throws(Knock.Failure) -> Knock.GuideActionResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Engagements.Reset: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Guides.Engagements.Reset.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "guides/engagements/reset"
        HTTP.Body.json(KnockContracts.API.V1.Users.Guides.Engagements.Reset.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Users.Guides.Engagements.Reset {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Users.Guides.Engagements.Reset.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var guideKey: String
        public var tenant: String?

        public init(guideKey: String, tenant: String? = nil) {
            self.guideKey = guideKey
            self.tenant = tenant
        }
    }
}
