public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.Channel.Messages {
    public struct Bulk: Sendable {
        package let contract: KnockContracts.API
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.Channel.Messages {
    public var bulk: Knock.Path.V1.Channel.Messages.Bulk { .init(contract: contract, channelId: channelId) }
}
