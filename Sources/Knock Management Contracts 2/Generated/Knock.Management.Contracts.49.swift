public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SourceProviders: SourceProviders.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Knock.Management.Failure) -> Knock.Management.SourceProvidersResponse
            func get(key: String, _ query: KnockManagementContracts2.V1.SourceProviders.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.SourceProviderResponse
        }
    }
}

extension KnockManagementContracts2.V1.SourceProviders: HTTP.Interface {}

extension KnockManagementContracts2.V1.SourceProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/source_providers"
    }
}

extension KnockManagementContracts2.V1.SourceProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/source_providers"
        \.key
        HTTP.Query.form(KnockManagementContracts2.V1.SourceProviders.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.SourceProviders {
    public enum Request {}
}

extension KnockManagementContracts2.V1.SourceProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [KnockManagementContracts2.V1.SourceProviders.Request.GetQuery.Include]?

        public init(include: [KnockManagementContracts2.V1.SourceProviders.Request.GetQuery.Include]? = nil) {
            self.include = include
        }
    }
}

extension KnockManagementContracts2.V1.SourceProviders.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.SourceProviders.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case branding
        case defaultActionMappings = "default_action_mappings"
        case examplePayloads = "example_payloads"
        case preprocessingScript = "preprocessing_script"
        case staticFields = "static_fields"
    }
}
