public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1 {
    public struct BulkOperation: Sendable {
        package let contract: KnockContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1 {
    public func bulkOperation(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Path.V1.BulkOperation { .init(contract: contract, id: id) }
}

extension Knock.Path.V1.BulkOperation {
    public func get() async throws(Knock.Failure) -> Knock.BulkOperation { try await self.contract.v1.bulkOperations.get(id: self.id) }
}
