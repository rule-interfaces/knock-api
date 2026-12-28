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
    public struct PreferenceCategories: PreferenceCategories.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Knock.Management.Failure) -> Knock.Management.PreferenceCategoriesResponse
            func upsert(name: String) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCategories.Reply.Upsert
            func delete(name: String) async throws(Knock.Management.Failure)
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCategories: HTTP.Interface {}

extension KnockManagementContracts2.V1.PreferenceCategories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/preference_categories"
    }
}

extension KnockManagementContracts2.V1.PreferenceCategories.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/preference_categories"
        \.name
    }
}

extension KnockManagementContracts2.V1.PreferenceCategories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/preference_categories"
        \.name
    }
}

extension KnockManagementContracts2.V1.PreferenceCategories {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.PreferenceCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var preferenceCategory: Knock.Management.PreferenceCategory

        public init(preferenceCategory: Knock.Management.PreferenceCategory) {
            self.preferenceCategory = preferenceCategory
        }
    }
}
