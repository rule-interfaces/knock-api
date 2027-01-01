public import Coder
public import IETF_RFC_9562
import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.ApiKeys {
    public struct Item: Sendable {
        package let contract: KnockManagementContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Management.Path.V1.ApiKeys {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Management.Path.V1.ApiKeys.Item { .init(contract: contract, id: id) }
}

extension Knock.Management.Path.V1.ApiKeys.Item {
    public func delete(environment: String? = nil) async throws(Knock.Management.Failure) {
        try await self.contract.v1.apiKeys.delete(id: self.id, KnockManagementContracts2.V1.ApiKeys.Request.DeleteQuery(environment: environment))
    }
}
