public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Tenants.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: KnockContracts.API.V1.Tenants.Bulk.Delete.RequestValues.CallAsFunctionQuery) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Tenants.Bulk.Delete: HTTP.Interface {}

extension KnockContracts.API.V1.Tenants.Bulk.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tenants/bulk/delete"
        HTTP.Query.form(KnockContracts.API.V1.Tenants.Bulk.Delete.RequestValues.CallAsFunctionQuery.self).minimum(1, "tenant_ids") { $0.tenantIds.count }
    }
}

extension KnockContracts.API.V1.Tenants.Bulk.Delete {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Tenants.Bulk.Delete.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var tenantIds: [String]

        public init(tenantIds: [String]) {
            self.tenantIds = tenantIds
        }
    }
}
