public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts2.V1.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Knock.Management.Failure) -> Knock.Management.BillingSummary
        }
    }
}

extension KnockManagementContracts2.V1.Billing.Summary: HTTP.Interface {}

extension KnockManagementContracts2.V1.Billing.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/summary"
    }
}
