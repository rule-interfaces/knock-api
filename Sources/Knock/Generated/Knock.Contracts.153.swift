public import Coder
public import IETF_RFC_9562
public import JSON
public import Knock_Types

extension Knock.Path.V1.User.Guides.Message {
    public struct Interacted: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let messageId: String
    }
}

extension Knock.Path.V1.User.Guides.Message {
    public var interacted: Knock.Path.V1.User.Guides.Message.Interacted { .init(contract: contract, userId: userId, messageId: messageId) }
}

extension Knock.Path.V1.User.Guides.Message.Interacted {
    public func mark(
        channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        guideKey: String,
        guideStepRef: String,
        metadata: JSON? = nil,
        tenant: String? = nil
    ) async throws(Knock.Failure) -> Knock.GuideActionResponse {
        try await self.contract.v1.users.guides.messages.interacted.mark(
            userId: self.userId,
            messageId: self.messageId,
            KnockContracts.API.V1.Users.Guides.Messages.Interacted.Request.MarkUserIdMessageId(
                channelId: channelId,
                guideId: guideId,
                guideKey: guideKey,
                guideStepRef: guideStepRef,
                metadata: metadata,
                tenant: tenant
            )
        )
    }
}
