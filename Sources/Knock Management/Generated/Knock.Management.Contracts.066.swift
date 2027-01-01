public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct Goal: Sendable {
        package let contract: KnockManagementContracts.API
        package let goalKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func goal(_ goalKey: String) -> Knock.Management.Path.V1.Goal { .init(contract: contract, goalKey: goalKey) }
}

extension Knock.Management.Path.V1.Goal {
    public func get(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Goal {
        try await self.contract.v1.goals.get(
            goalKey: self.goalKey,
            KnockManagementContracts1.V1.Goals.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        goal: Knock.Management.GoalRequest,
        environment: String? = nil,
        annotate: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.Upsert {
        try await self.contract.v1.goals.upsert(
            goalKey: self.goalKey,
            KnockManagementContracts1.V1.Goals.Request.UpsertQuery(environment: environment, annotate: annotate),
            KnockManagementContracts1.V1.Goals.Request.Upsert(goal: goal)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.Archive {
        try await self.contract.v1.goals.archive(goalKey: self.goalKey, KnockManagementContracts1.V1.Goals.Request.ArchiveQuery(environment: environment))
    }

    public func clone(clone: Knock.Management.CloneGoalRequest, environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.Clone {
        try await self.contract.v1.goals.clone(
            goalKey: self.goalKey,
            KnockManagementContracts1.V1.Goals.Request.CloneQuery(environment: environment),
            KnockManagementContracts1.V1.Goals.Request.Clone(clone: clone)
        )
    }
}
