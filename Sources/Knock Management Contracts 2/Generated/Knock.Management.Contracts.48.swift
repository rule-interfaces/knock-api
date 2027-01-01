public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var messages: KnockManagementContracts2.V1.Analytics.Messages { get }
        }
    }
}

extension KnockManagementContracts2.V1.Analytics: HTTP.Interface {}
