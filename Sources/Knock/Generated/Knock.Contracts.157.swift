public import Knock_Types

extension Knock.Path.V1.User {
    public struct Subscriptions: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var subscriptions: Knock.Path.V1.User.Subscriptions { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.Subscriptions {
    public func list(
        include: [String]? = nil,
        objects: [Knock.RecipientReferenceForm]? = nil,
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Knock.Failure) -> Knock.ListSubscriptionsResponse {
        try await self.contract.v1.users.subscriptions.list(
            userId: self.userId,
            KnockContracts.API.V1.Users.Subscriptions.Request.ListQuery(include: include, objects: objects, after: after, before: before, pageSize: pageSize)
        )
    }
}
