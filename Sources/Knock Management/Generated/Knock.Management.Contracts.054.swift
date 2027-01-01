public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Goal {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let goalKey: String
    }
}

extension Knock.Management.Path.V1.Goal {
    public var validate: Knock.Management.Path.V1.Goal.Validate { .init(contract: contract, goalKey: goalKey) }
}

extension Knock.Management.Path.V1.Goal.Validate {
    public func callAsFunction(
        goal: Knock.Management.GoalRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Validate.Reply.CallAsFunction {
        try await self.contract.v1.goals.validate(
            goalKey: self.goalKey,
            KnockManagementContracts1.V1.Goals.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Goals.Validate.RequestValues.CallAsFunction(goal: goal)
        )
    }
}
