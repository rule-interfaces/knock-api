public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var delete: KnockContracts.API.V1.Objects.Bulk.Delete { get }
            var subscriptions: KnockContracts.API.V1.Objects.Bulk.Subscriptions { get }
            var set: KnockContracts.API.V1.Objects.Bulk.Set { get }
        }
    }
}

extension KnockContracts.API.V1.Objects.Bulk: HTTP.Interface {}
