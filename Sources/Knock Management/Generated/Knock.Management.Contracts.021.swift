import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Assets {
    public struct Uploads: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.Assets {
    public var uploads: Knock.Management.Path.V1.Assets.Uploads { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Assets.Uploads {
    public func create(contentLength: Int64, mimeType: String, filename: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.AssetUpload {
        try await self.contract.v1.assets.uploads.create(KnockManagementContracts1.V1.Assets.Uploads.Request.Create(contentLength: contentLength, mimeType: mimeType, filename: filename))
    }
}
