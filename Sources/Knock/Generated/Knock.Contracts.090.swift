public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var bulk: KnockContracts.API.V1.Channels.Messages.Bulk { get }
        }
    }
}

extension KnockContracts.API.V1.Channels.Messages: HTTP.Interface {}
