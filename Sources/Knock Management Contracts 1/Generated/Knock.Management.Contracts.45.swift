public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Defaults: Defaults.Interface, Sendable {
        public protocol Interface {
            func get(environmentSlug: String) async throws(Knock.Management.Failure) -> Knock.Management.EnvironmentDefaults
            func upsert(
                environmentSlug: String,
                _ request: KnockManagementContracts1.V1.Environments.Defaults.Request.Upsert
            ) async throws(Knock.Management.Failure) -> Knock.Management.EnvironmentDefaults
        }
    }
}

extension KnockManagementContracts1.V1.Environments.Defaults: HTTP.Interface {}

extension KnockManagementContracts1.V1.Environments.Defaults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/environments"
        \.environmentSlug
        "defaults"
    }
}

extension KnockManagementContracts1.V1.Environments.Defaults.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/environments"
        \.environmentSlug
        "defaults"
        HTTP.Body.json(KnockManagementContracts1.V1.Environments.Defaults.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Environments.Defaults {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Environments.Defaults.Request {
    @Coded(keys: .snake)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var preferenceSet: Knock.Management.EnvironmentDefaultsPreferenceSet?

        public init(preferenceSet: Knock.Management.EnvironmentDefaultsPreferenceSet? = nil) {
            self.preferenceSet = preferenceSet
        }
    }
}
