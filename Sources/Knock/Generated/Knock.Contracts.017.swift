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
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: KnockContracts.API.V1.Users.Bulk.Delete.RequestValues.CallAsFunction) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Users.Bulk.Delete: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Bulk.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/bulk/delete"
        HTTP.Body.json(KnockContracts.API.V1.Users.Bulk.Delete.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Users.Bulk.Delete {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Users.Bulk.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]

        public init(userIds: [String]) {
            self.userIds = userIds
        }
    }
}
