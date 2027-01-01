public import Coder
public import IETF_RFC_3339
import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Guide {
    public struct Analytics: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideKey: String
    }
}

extension Knock.Management.Path.V1.Guide {
    public var analytics: Knock.Management.Path.V1.Guide.Analytics { .init(contract: contract, guideKey: guideKey) }
}

extension Knock.Management.Path.V1.Guide.Analytics {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.GuideAnalytics {
        try await self.contract.v1.guides.analytics.get(
            guideKey: self.guideKey,
            KnockManagementContracts1.V1.Guides.Analytics.Request.GetQuery(environment: environment, branch: branch, startingAt: startingAt, endingAt: endingAt)
        )
    }
}
