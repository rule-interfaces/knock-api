public import Knock_Types

extension Knock.Path.V1.Object {
    public struct ChannelData: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
    }
}

extension Knock.Path.V1.Object {
    public var channelData: Knock.Path.V1.Object.ChannelData { .init(contract: contract, collection: collection, objectId: objectId) }
}
