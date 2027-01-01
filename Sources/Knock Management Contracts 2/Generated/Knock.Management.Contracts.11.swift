public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func replace(hostname: String) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Domains.Verify.Reply.Replace
        }
    }
}

extension KnockManagementContracts2.V1.Domains.Verify: HTTP.Interface {}

extension KnockManagementContracts2.V1.Domains.Verify.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/domains"
        \.hostname
        "verify"
    }
}

extension KnockManagementContracts2.V1.Domains.Verify {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Domains.Verify.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var domain: Knock.Management.Domain

        public init(domain: Knock.Management.Domain) {
            self.domain = domain
        }
    }
}
