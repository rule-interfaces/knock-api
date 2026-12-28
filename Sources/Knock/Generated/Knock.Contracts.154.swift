public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.User.Guides.Message {
    public struct Archived: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let messageId: String
    }
}

extension Knock.Path.V1.User.Guides.Message {
    public var archived: Knock.Path.V1.User.Guides.Message.Archived { .init(contract: contract, userId: userId, messageId: messageId) }
}

extension Knock.Path.V1.User.Guides.Message.Archived {
    public func mark(
        channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        guideKey: String,
        guideStepRef: String,
        isFinal: Bool? = nil,
        tenant: String? = nil,
        unthrottled: Bool? = nil
    ) async throws(Knock.Failure) -> Knock.GuideActionResponse {
        try await self.contract.v1.users.guides.messages.archived.mark(
            userId: self.userId,
            messageId: self.messageId,
            KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdMessageId(
                channelId: channelId,
                guideId: guideId,
                guideKey: guideKey,
                guideStepRef: guideStepRef,
                isFinal: isFinal,
                tenant: tenant,
                unthrottled: unthrottled
            )
        )
    }
}
