public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Notify {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: KnockContracts.API.V1.Notify.Cancel.RequestValues.CallAsFunction) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Notify.Cancel: HTTP.Interface {}

extension KnockContracts.API.V1.Notify.Cancel.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notify/cancel"
        HTTP.Body.json(KnockContracts.API.V1.Notify.Cancel.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Notify.Cancel {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Notify.Cancel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var cancellationKey: String
        public var name: String
        public var recipients: [Knock.RecipientReference]?

        public init(cancellationKey: String, name: String, recipients: [Knock.RecipientReference]? = nil) {
            self.cancellationKey = cancellationKey
            self.name = name
            self.recipients = recipients
        }
    }
}
