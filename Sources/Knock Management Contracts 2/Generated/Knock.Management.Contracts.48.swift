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

extension KnockManagementContracts2.V1.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exchange: Exchange.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ApiKeys.Exchange.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange: HTTP.Interface {}

extension KnockManagementContracts2.V1.ApiKeys.Exchange.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/api_keys/exchange"
        HTTP.Query.form(KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var type: KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery.TypeValue?

        public init(environment: String? = nil, type: KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery.TypeValue? = nil) {
            self.environment = environment
            self.type = type
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery.TypeValue {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case secret
        case `public`
    }
}
