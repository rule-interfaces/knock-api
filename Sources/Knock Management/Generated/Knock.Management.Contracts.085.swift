public import Coder
public import IETF_RFC_3339
import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Source {
    public struct Logs: Sendable {
        package let contract: KnockManagementContracts.API
        package let key: String
    }
}

extension Knock.Management.Path.V1.Source {
    public var logs: Knock.Management.Path.V1.Source.Logs { .init(contract: contract, key: key) }
}

extension Knock.Management.Path.V1.Source.Logs {
    public func list(
        environment: String? = nil,
        date: String? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        event: String? = nil,
        id: String? = nil,
        include: [String]? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.SourceLogsResponse {
        try await self.contract.v1.sources.logs.list(
            key: self.key,
            KnockManagementContracts1.V1.Sources.Logs.Request.ListQuery(
                environment: environment,
                date: date,
                startingAt: startingAt,
                endingAt: endingAt,
                event: event,
                id: id,
                include: include,
                after: after,
                before: before,
                limit: limit
            )
        )
    }
}
