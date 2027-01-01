public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1.HeadlessAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claim: Claim.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccountClaim
        }
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Claim: HTTP.Interface {}

extension KnockManagementContracts2.V1.HeadlessAccounts.Claim.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/headless_accounts/claim"
        HTTP.Body.json(KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Claim {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(email: Coder::Coder.Text<Email::Email.Address>) {
            self.email = email
        }
    }
}
