public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: KnockContracts.API.V1 { get }
        }
    }
}

extension KnockContracts.API: HTTP.Interface {}
