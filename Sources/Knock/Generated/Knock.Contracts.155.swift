public import Coder
public import IETF_RFC_9562
public import JSON
public import Knock_Types

extension Knock.Path.V1.User.Guides.Message {
    public struct Seen: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let messageId: String
    }
}

extension Knock.Path.V1.User.Guides.Message {
    public var seen: Knock.Path.V1.User.Guides.Message.Seen { .init(contract: contract, userId: userId, messageId: messageId) }
}

extension Knock.Path.V1.User.Guides.Message.Seen {
    public func mark(
        channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        content: JSON,
        guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        guideKey: String,
        guideStepRef: String,
        data: JSON? = nil,
        tenant: String? = nil
    ) async throws(Knock.Failure) -> Knock.GuideActionResponse {
        try await self.contract.v1.users.guides.messages.seen.mark(
            userId: self.userId,
            messageId: self.messageId,
            KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdMessageId(
                channelId: channelId,
                content: content,
                guideId: guideId,
                guideKey: guideKey,
                guideStepRef: guideStepRef,
                data: data,
                tenant: tenant
            )
        )
    }
}
