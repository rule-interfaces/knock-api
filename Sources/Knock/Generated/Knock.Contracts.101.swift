public import Knock_Types

extension Knock.Path.V1.Users.Bulk {
    public struct Preferences: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Users.Bulk {
    public var preferences: Knock.Path.V1.Users.Bulk.Preferences { .init(contract: contract) }
}

extension Knock.Path.V1.Users.Bulk.Preferences {
    public func set(preferences: Knock.BulkPreferenceSetRequest, userIds: [String]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.users.bulk.preferences.set(KnockContracts.API.V1.Users.Bulk.Preferences.Request.Set(preferences: preferences, userIds: userIds))
    }
}
