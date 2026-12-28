public import Knock_Types

extension Knock.Path.V1 {
    public struct Collection: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1 {
    public func collection(_ collection: String) -> Knock.Path.V1.Collection { .init(contract: contract, collection: collection) }
}

extension Knock.Path.V1.Collection {
    public func list(after: String? = nil, before: String? = nil, pageSize: Int64? = nil, include: [String]? = nil) async throws(Knock.Failure) -> Knock.ListObjectsResponse {
        try await self.contract.v1.objects.list(collection: self.collection, KnockContracts.API.V1.Objects.Request.ListQuery(after: after, before: before, pageSize: pageSize, include: include))
    }
}
