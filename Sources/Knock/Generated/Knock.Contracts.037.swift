public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(collection: String, _ request: KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects"
        \.collection
        "bulk/subscriptions/add"
        HTTP.Body.json(KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var subscriptions: [KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction.Subscriptions]

        public init(subscriptions: [KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction.Subscriptions]) {
            self.subscriptions = subscriptions
        }
    }
}

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscriptions: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var recipients: [Knock.RecipientRequest]
        public var properties: JSON?

        public init(id: String, recipients: [Knock.RecipientRequest], properties: JSON? = nil) {
            self.id = id
            self.recipients = recipients
            self.properties = properties
        }
    }
}
