public import Coder
public import IETF_RFC_9562
public import JSON
public import Knock_Types

extension Knock.Path.V1.User.Guides.Messages {
    public struct Interacted: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.Guides.Messages {
    public var interacted: Knock.Path.V1.User.Guides.Messages.Interacted { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.Guides.Messages.Interacted {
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
            KnockContracts.API.V1.Users.Guides.Messages.Interacted.Request.MarkUserIdRequest(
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
