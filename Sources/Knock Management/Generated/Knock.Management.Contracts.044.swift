public import Coder
public import IETF_RFC_3339
public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct ApiLogs: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var apiLogs: Knock.Management.Path.V1.ApiLogs { .init(contract: contract) }
}

extension Knock.Management.Path.V1.ApiLogs {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        status: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Status? = nil,
        endpointType: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType? = nil,
        path: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Path? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ApiLogs.Reply.GetQuery {
        try await self.contract.v1.apiLogs.get(
            KnockManagementContracts2.V1.ApiLogs.Request.GetQuery(
                environment: environment,
                branch: branch,
                status: status,
                endpointType: endpointType,
                path: path,
                startingAt: startingAt,
                endingAt: endingAt,
                after: after,
                before: before,
                limit: limit
            )
        )
    }
}
