public import Coder
public import IETF_RFC_9562
import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Member: Sendable {
        package let contract: KnockManagementContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Management.Path.V1 {
    public func member(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Management.Path.V1.Member { .init(contract: contract, id: id) }
}

extension Knock.Management.Path.V1.Member {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Member { try await self.contract.v1.members.get(id: self.id) }

    public func remove() async throws(Knock.Management.Failure) { try await self.contract.v1.members.remove(id: self.id) }
}
