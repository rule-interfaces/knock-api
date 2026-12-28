public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Schedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var create: KnockContracts.API.V1.Schedules.Bulk.Create { get }
        }
    }
}

extension KnockContracts.API.V1.Schedules.Bulk: HTTP.Interface {}
