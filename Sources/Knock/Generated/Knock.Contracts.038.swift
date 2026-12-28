public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Objects.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var delete: KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete { get }
            var add: KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add { get }
        }
    }
}

extension KnockContracts.API.V1.Objects.Bulk.Subscriptions: HTTP.Interface {}
