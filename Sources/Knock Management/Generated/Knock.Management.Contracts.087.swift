public import Coder
public import IETF_RFC_9562
public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Asset: Sendable {
        package let contract: KnockManagementContracts.API
        package let assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Management.Path.V1 {
    public func asset(_ assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Management.Path.V1.Asset { .init(contract: contract, assetId: assetId) }
}

extension Knock.Management.Path.V1.Asset {
    public func archive() async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Assets.Reply.Archive { try await self.contract.v1.assets.archive(assetId: self.assetId) }
}
