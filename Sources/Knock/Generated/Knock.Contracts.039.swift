public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Objects.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: KnockContracts.API.V1.Objects.Bulk.Set.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(collection: String, _ request: KnockContracts.API.V1.Objects.Bulk.Set.RequestValues.CallAsFunction) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Objects.Bulk.Set: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.Bulk.Set.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects"
        \.collection
        "bulk/set"
        HTTP.Body.json(KnockContracts.API.V1.Objects.Bulk.Set.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Objects.Bulk.Set {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Objects.Bulk.Set.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var objects: [Knock.BulkSetObjectRequest]

        public init(objects: [Knock.BulkSetObjectRequest]) {
            self.objects = objects
        }
    }
}
