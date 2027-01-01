public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whoami: Whoami.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Knock.Management.Failure) -> Knock.Management.WhoamiResponse
        }
    }
}

extension KnockManagementContracts1.V1.Whoami: HTTP.Interface {}

extension KnockManagementContracts1.V1.Whoami.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/whoami"
    }
}
