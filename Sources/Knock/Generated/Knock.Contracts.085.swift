public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audiences: Audiences.Interface, Sendable {
        public protocol Interface {
            var members: KnockContracts.API.V1.Audiences.Members { get }
        }
    }
}

extension KnockContracts.API.V1.Audiences: HTTP.Interface {}
