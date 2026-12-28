public import Knock_Types

extension Knock.Path.V1.Schedules.Bulk {
    public struct Create: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Schedules.Bulk {
    public var create: Knock.Path.V1.Schedules.Bulk.Create { .init(contract: contract) }
}

extension Knock.Path.V1.Schedules.Bulk.Create {
    public func callAsFunction(schedules: [KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.schedules.bulk.create(KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction(schedules: schedules))
    }
}
