public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Assets: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var assets: Knock.Management.Path.V1.Assets { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Assets {
    public func list(after: String? = nil, before: String? = nil, limit: Int64? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Assets.Reply.List {
        try await self.contract.v1.assets.list(KnockManagementContracts1.V1.Assets.Request.ListQuery(after: after, before: before, limit: limit))
    }

    public func create(filename: String, key: String) async throws(Knock.Management.Failure) -> Knock.Management.Asset {
        try await self.contract.v1.assets.create(KnockManagementContracts1.V1.Assets.Request.Create(filename: filename, key: key))
    }
}
