public import Knock_Types

extension Knock.Path.V1 {
    public struct Users: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var users: Knock.Path.V1.Users { .init(contract: contract) }
}

extension Knock.Path.V1.Users {
    public func list(
        include: [String]? = nil,
        order: KnockContracts.API.V1.Users.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Knock.Failure) -> Knock.ListUsersResponse {
        try await self.contract.v1.users.list(KnockContracts.API.V1.Users.Request.ListQuery(include: include, order: order, after: after, before: before, pageSize: pageSize))
    }
}
