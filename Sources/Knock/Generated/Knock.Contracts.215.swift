public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.Channel {
    public struct Messages: Sendable {
        package let contract: KnockContracts.API
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.Channel {
    public var messages: Knock.Path.V1.Channel.Messages { .init(contract: contract, channelId: channelId) }
}
