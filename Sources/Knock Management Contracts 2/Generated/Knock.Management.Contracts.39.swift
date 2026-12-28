public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1.PreferenceCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: KnockManagementContracts2.V1.PreferenceCenter.Reset.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reset.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reset: HTTP.Interface {}

extension KnockManagementContracts2.V1.PreferenceCenter.Reset.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/preference_center/reset"
        HTTP.Query.form(KnockManagementContracts2.V1.PreferenceCenter.Reset.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reset {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reset.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reset {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var config: JSON?
        public var enabled: Bool?

        public init(config: JSON? = nil, enabled: Bool? = nil) {
            self.config = config
            self.enabled = enabled
        }
    }
}
