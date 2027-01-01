public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts2.V1.HeadlessAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccountStatus
        }
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Status: HTTP.Interface {}

extension KnockManagementContracts2.V1.HeadlessAccounts.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/headless_accounts/status"
    }
}
