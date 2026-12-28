public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Users.Guides {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var interacted: KnockContracts.API.V1.Users.Guides.Messages.Interacted { get }
            var archived: KnockContracts.API.V1.Users.Guides.Messages.Archived { get }
            var seen: KnockContracts.API.V1.Users.Guides.Messages.Seen { get }
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages: HTTP.Interface {}
