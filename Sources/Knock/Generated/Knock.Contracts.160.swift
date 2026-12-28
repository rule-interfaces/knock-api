public import Knock_Types

extension Knock.Path.V1.User {
    public struct Schedules: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var schedules: Knock.Path.V1.User.Schedules { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.Schedules {
    public func list(workflow: String? = nil, tenant: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListSchedulesResponse {
        try await self.contract.v1.users.schedules.list(
            userId: self.userId,
            KnockContracts.API.V1.Users.Schedules.Request.ListQuery(workflow: workflow, tenant: tenant, after: after, before: before, pageSize: pageSize)
        )
    }
}
