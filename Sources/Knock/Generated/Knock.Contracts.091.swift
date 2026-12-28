public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var messages: KnockContracts.API.V1.Channels.Messages { get }
        }
    }
}

extension KnockContracts.API.V1.Channels: HTTP.Interface {}
