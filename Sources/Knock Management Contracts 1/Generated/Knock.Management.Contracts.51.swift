public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var preview: KnockManagementContracts1.V1.Templates.Preview { get }
        }
    }
}

extension KnockManagementContracts1.V1.Templates: HTTP.Interface {}
