public import Knock_Types

extension Knock.Path.V1.User.Guides.Engagements {
    public struct Reset: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.Guides.Engagements {
    public var reset: Knock.Path.V1.User.Guides.Engagements.Reset { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.Guides.Engagements.Reset {
    public func callAsFunction(guideKey: String, tenant: String? = nil) async throws(Knock.Failure) -> Knock.GuideActionResponse {
        try await self.contract.v1.users.guides.engagements.reset(
            userId: self.userId,
            KnockContracts.API.V1.Users.Guides.Engagements.Reset.RequestValues.CallAsFunction(guideKey: guideKey, tenant: tenant)
        )
    }
}
