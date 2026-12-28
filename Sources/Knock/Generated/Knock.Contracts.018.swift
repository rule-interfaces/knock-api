public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Users.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identify: Identify.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: KnockContracts.API.V1.Users.Bulk.Identify.RequestValues.CallAsFunction) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Users.Bulk.Identify: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Bulk.Identify.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/bulk/identify"
        HTTP.Body.json(KnockContracts.API.V1.Users.Bulk.Identify.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Users.Bulk.Identify {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Users.Bulk.Identify.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var users: [Knock.InlineIdentifyUserRequest]

        public init(users: [Knock.InlineIdentifyUserRequest]) {
            self.users = users
        }
    }
}
