public import Knock_Types

extension Knock.Path.V1.Object {
    public struct Schedules: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
    }
}

extension Knock.Path.V1.Object {
    public var schedules: Knock.Path.V1.Object.Schedules { .init(contract: contract, collection: collection, objectId: objectId) }
}

extension Knock.Path.V1.Object.Schedules {
    public func list(tenant: String? = nil, workflow: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListSchedulesResponse {
        try await self.contract.v1.objects.schedules.list(
            collection: self.collection,
            objectId: self.objectId,
            KnockContracts.API.V1.Objects.Schedules.Request.ListQuery(tenant: tenant, workflow: workflow, after: after, before: before, pageSize: pageSize)
        )
    }
}
