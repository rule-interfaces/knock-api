public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Users.Guides {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Engagements: Engagements.Interface, Sendable {
        public protocol Interface {
            var reset: KnockContracts.API.V1.Users.Guides.Engagements.Reset { get }
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Engagements: HTTP.Interface {}
