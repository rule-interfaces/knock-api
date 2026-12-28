public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hightouch: Hightouch.Interface, Sendable {
        public protocol Interface {
            var embeddedDestination: KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination { get }
        }
    }
}

extension KnockContracts.API.V1.Integrations.Hightouch: HTTP.Interface {}

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var census: KnockContracts.API.V1.Integrations.Census { get }
            var hightouch: KnockContracts.API.V1.Integrations.Hightouch { get }
        }
    }
}

extension KnockContracts.API.V1.Integrations: HTTP.Interface {}
