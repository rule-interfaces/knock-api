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
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            func set(_ request: KnockContracts.API.V1.Users.Bulk.Preferences.Request.Set) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Users.Bulk.Preferences: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Bulk.Preferences.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/bulk/preferences"
        HTTP.Body.json(KnockContracts.API.V1.Users.Bulk.Preferences.Request.Set.self)
    }
}

extension KnockContracts.API.V1.Users.Bulk.Preferences {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Bulk.Preferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var preferences: Knock.BulkPreferenceSetRequest
        public var userIds: [String]

        public init(preferences: Knock.BulkPreferenceSetRequest, userIds: [String]) {
            self.preferences = preferences
            self.userIds = userIds
        }
    }
}
