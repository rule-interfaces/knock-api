public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Variable: Sendable {
        package let contract: KnockManagementContracts.API
        package let key: String
    }
}

extension Knock.Management.Path.V1 {
    public func variable(_ key: String) -> Knock.Management.Path.V1.Variable { .init(contract: contract, key: key) }
}

extension Knock.Management.Path.V1.Variable {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Variable { try await self.contract.v1.variables.get(key: self.key) }

    public func upsert(
        type: KnockManagementContracts1.V1.Variables.Request.Upsert.TypeValue,
        description: String? = nil,
        environmentValues: [String: String]? = nil,
        value: String? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.Variable {
        try await self.contract.v1.variables.upsert(
            key: self.key,
            KnockManagementContracts1.V1.Variables.Request.Upsert(type: type, description: description, environmentValues: environmentValues, value: value)
        )
    }

    public func delete(environment: String? = nil) async throws(Knock.Management.Failure) {
        try await self.contract.v1.variables.delete(key: self.key, KnockManagementContracts1.V1.Variables.Request.DeleteQuery(environment: environment))
    }
}
