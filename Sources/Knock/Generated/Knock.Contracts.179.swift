public import JSON
public import Knock_Types

extension Knock.Path.V1.Object {
    public struct Subscriptions: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
    }
}

extension Knock.Path.V1.Object {
    public var subscriptions: Knock.Path.V1.Object.Subscriptions { .init(contract: contract, collection: collection, objectId: objectId) }
}

extension Knock.Path.V1.Object.Subscriptions {
    public func list(
        mode: KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery.Mode? = nil,
        include: [String]? = nil,
        recipients: [Knock.RecipientReferenceForm]? = nil,
        objects: [Knock.ObjectReferenceForm]? = nil,
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Knock.Failure) -> Knock.ListSubscriptionsResponse {
        try await self.contract.v1.objects.subscriptions.list(
            collection: self.collection,
            objectId: self.objectId,
            KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery(mode: mode, include: include, recipients: recipients, objects: objects, after: after, before: before, pageSize: pageSize)
        )
    }

    public func add(recipients: [Knock.RecipientRequest], properties: JSON? = nil) async throws(Knock.Failure) -> [Knock.Subscription] {
        try await self.contract.v1.objects.subscriptions.add(
            collection: self.collection,
            objectId: self.objectId,
            KnockContracts.API.V1.Objects.Subscriptions.Request.Add(recipients: recipients, properties: properties)
        )
    }

    public func delete(recipients: [Knock.RecipientReference]) async throws(Knock.Failure) -> [Knock.Subscription] {
        try await self.contract.v1.objects.subscriptions.delete(
            collection: self.collection,
            objectId: self.objectId,
            KnockContracts.API.V1.Objects.Subscriptions.Request.Delete(recipients: recipients)
        )
    }
}
