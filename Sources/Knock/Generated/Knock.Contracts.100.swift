public import Knock_Types

extension Knock.Path.V1.Users.Bulk {
    public struct Identify: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Users.Bulk {
    public var identify: Knock.Path.V1.Users.Bulk.Identify { .init(contract: contract) }
}

extension Knock.Path.V1.Users.Bulk.Identify {
    public func callAsFunction(users: [Knock.InlineIdentifyUserRequest]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.users.bulk.identify(KnockContracts.API.V1.Users.Bulk.Identify.RequestValues.CallAsFunction(users: users))
    }
}
