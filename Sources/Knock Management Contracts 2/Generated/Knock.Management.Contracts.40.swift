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

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreferenceCenter: PreferenceCenter.Interface, Sendable {
        public protocol Interface {
            var reset: KnockManagementContracts2.V1.PreferenceCenter.Reset { get }
            func get(_ query: KnockManagementContracts2.V1.PreferenceCenter.Request.GetQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reply.Get
            func upsert(
                _ query: KnockManagementContracts2.V1.PreferenceCenter.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.PreferenceCenter.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reply.Upsert
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter: HTTP.Interface {}

extension KnockManagementContracts2.V1.PreferenceCenter.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/preference_center"
        HTTP.Query.form(KnockManagementContracts2.V1.PreferenceCenter.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/preference_center"
        HTTP.Query.form(KnockManagementContracts2.V1.PreferenceCenter.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.PreferenceCenter.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter {
    public enum Request {}
}

extension KnockManagementContracts2.V1.PreferenceCenter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var enabled: Bool?

        public init(config: JSON, enabled: Bool? = nil) {
            self.config = config
            self.enabled = enabled
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var config: JSON?
        public var enabled: Bool?

        public init(config: JSON? = nil, enabled: Bool? = nil) {
            self.config = config
            self.enabled = enabled
        }
    }
}

extension KnockManagementContracts2.V1.PreferenceCenter.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var config: JSON?
        public var enabled: Bool?

        public init(config: JSON? = nil, enabled: Bool? = nil) {
            self.config = config
            self.enabled = enabled
        }
    }
}
