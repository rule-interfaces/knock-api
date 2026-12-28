public import Knock_Types

extension Knock.Path.V1.Users.Bulk {
    public struct Delete: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Users.Bulk {
    public var delete: Knock.Path.V1.Users.Bulk.Delete { .init(contract: contract) }
}

extension Knock.Path.V1.Users.Bulk.Delete {
    public func callAsFunction(userIds: [String]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.users.bulk.delete(KnockContracts.API.V1.Users.Bulk.Delete.RequestValues.CallAsFunction(userIds: userIds))
    }
}
