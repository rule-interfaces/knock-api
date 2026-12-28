public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var set: KnockContracts.API.V1.Tenants.Bulk.Set { get }
            var delete: KnockContracts.API.V1.Tenants.Bulk.Delete { get }
        }
    }
}

extension KnockContracts.API.V1.Tenants.Bulk: HTTP.Interface {}
