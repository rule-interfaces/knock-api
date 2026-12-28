public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.User.Guides.Messages {
    public struct Archived: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.Guides.Messages {
    public var archived: Knock.Path.V1.User.Guides.Messages.Archived { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.Guides.Messages.Archived {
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
            KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdRequest(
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

    public func delete(guideKey: String, tenant: String? = nil) async throws(Knock.Failure) -> Knock.GuideActionResponse {
        try await self.contract.v1.users.guides.messages.archived.delete(userId: self.userId, KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.Delete(guideKey: guideKey, tenant: tenant))
    }
}
