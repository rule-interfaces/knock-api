public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            var exchange: KnockManagementContracts2.V1.ApiKeys.Exchange { get }
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys: HTTP.Interface {}
