public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var preview: KnockManagementContracts2.V1.Templates.Preview { get }
        }
    }
}

extension KnockManagementContracts2.V1.Templates: HTTP.Interface {}
