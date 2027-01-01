public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts2.V1.HeadlessAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenge: Challenge.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccountChallenge
        }
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Challenge: HTTP.Interface {}

extension KnockManagementContracts2.V1.HeadlessAccounts.Challenge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/headless_accounts/challenge"
    }
}
