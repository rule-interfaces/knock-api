public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1 {
    public struct Channel: Sendable {
        package let contract: KnockContracts.API
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1 {
    public func channel(_ channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Path.V1.Channel { .init(contract: contract, channelId: channelId) }
}
