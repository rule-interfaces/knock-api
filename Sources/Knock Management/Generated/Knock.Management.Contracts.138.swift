import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Request: Sendable {
        package let contract: KnockManagementContracts.API
        package let requestId: String
    }
}

extension Knock.Management.Path.V1 {
    public func request(_ requestId: String) -> Knock.Management.Path.V1.Request { .init(contract: contract, requestId: requestId) }
}

extension Knock.Management.Path.V1.Request {
    public func get(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.ApiLog {
        try await self.contract.v1.apiLogs.get(requestId: self.requestId, KnockManagementContracts2.V1.ApiLogs.Request.GetRequestIdQuery(environment: environment, branch: branch))
    }
}
