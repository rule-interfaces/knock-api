public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var summary: KnockManagementContracts2.V1.Billing.Summary { get }
        }
    }
}

extension KnockManagementContracts2.V1.Billing: HTTP.Interface {}
