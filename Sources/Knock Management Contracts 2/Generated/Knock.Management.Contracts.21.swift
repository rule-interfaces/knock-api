public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HeadlessAccounts: HeadlessAccounts.Interface, Sendable {
        public protocol Interface {
            var challenge: KnockManagementContracts2.V1.HeadlessAccounts.Challenge { get }
            var status: KnockManagementContracts2.V1.HeadlessAccounts.Status { get }
            var claim: KnockManagementContracts2.V1.HeadlessAccounts.Claim { get }
            func create(_ request: KnockManagementContracts2.V1.HeadlessAccounts.Request.Create) async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccount
        }
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts: HTTP.Interface {}

extension KnockManagementContracts2.V1.HeadlessAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/headless_accounts"
        HTTP.Body.json(KnockManagementContracts2.V1.HeadlessAccounts.Request.Create.self)
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts {
    public enum Request {}
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var proofOfWork: KnockManagementContracts2.V1.HeadlessAccounts.Request.Create.ProofOfWork?

        public init(proofOfWork: KnockManagementContracts2.V1.HeadlessAccounts.Request.Create.ProofOfWork? = nil) {
            self.proofOfWork = proofOfWork
        }
    }
}

extension KnockManagementContracts2.V1.HeadlessAccounts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfWork: Hashable, Sendable, JSON.Coded {
        public var challenge: String
        public var nonce: String

        public init(challenge: String, nonce: String) {
            self.challenge = challenge
            self.nonce = nonce
        }
    }
}
