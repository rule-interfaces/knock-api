public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Census: Census.Interface, Sendable {
        public protocol Interface {
            var customDestination: KnockContracts.API.V1.Integrations.Census.CustomDestination { get }
        }
    }
}

extension KnockContracts.API.V1.Integrations.Census: HTTP.Interface {}
