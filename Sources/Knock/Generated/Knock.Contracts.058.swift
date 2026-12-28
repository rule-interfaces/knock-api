public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var archived: KnockContracts.API.V1.Messages.Batch.Archived { get }
            var unarchived: KnockContracts.API.V1.Messages.Batch.Unarchived { get }
            var interacted: KnockContracts.API.V1.Messages.Batch.Interacted { get }
            var unseen: KnockContracts.API.V1.Messages.Batch.Unseen { get }
            var unread: KnockContracts.API.V1.Messages.Batch.Unread { get }
            var seen: KnockContracts.API.V1.Messages.Batch.Seen { get }
            var read: KnockContracts.API.V1.Messages.Batch.Read { get }
            var content: KnockContracts.API.V1.Messages.Batch.Content { get }
        }
    }
}

extension KnockContracts.API.V1.Messages.Batch: HTTP.Interface {}
