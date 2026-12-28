public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Knock_Types

extension Knock.Path.V1 {
    public struct Schedules: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var schedules: Knock.Path.V1.Schedules { .init(contract: contract) }
}

extension Knock.Path.V1.Schedules {
    public func list(
        workflow: String,
        recipients: [Knock.RecipientReferenceForm]? = nil,
        tenant: String? = nil,
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Knock.Failure) -> Knock.ListSchedulesResponse {
        try await self.contract.v1.schedules.list(
            KnockContracts.API.V1.Schedules.Request.ListQuery(workflow: workflow, recipients: recipients, tenant: tenant, after: after, before: before, pageSize: pageSize)
        )
    }

    public func create(
        recipients: [Knock.RecipientRequest],
        workflow: String,
        actor: KnockContracts.API.V1.Schedules.Request.Create.Actor? = nil,
        data: JSON? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        repeats: [Knock.ScheduleRepeatRule]? = nil,
        scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tenant: KnockContracts.API.V1.Schedules.Request.Create.Tenant? = nil
    ) async throws(Knock.Failure) -> [Knock.Schedule] {
        try await self.contract.v1.schedules.create(
            KnockContracts.API.V1.Schedules.Request.Create(
                recipients: recipients,
                workflow: workflow,
                actor: actor,
                data: data,
                endingAt: endingAt,
                repeats: repeats,
                scheduledAt: scheduledAt,
                tenant: tenant
            )
        )
    }

    public func update(
        scheduleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        actor: KnockContracts.API.V1.Schedules.Request.Update.Actor? = nil,
        data: JSON? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        repeats: [Knock.ScheduleRepeatRule]? = nil,
        scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tenant: KnockContracts.API.V1.Schedules.Request.Update.Tenant? = nil
    ) async throws(Knock.Failure) -> [Knock.Schedule] {
        try await self.contract.v1.schedules.update(
            KnockContracts.API.V1.Schedules.Request.Update(scheduleIds: scheduleIds, actor: actor, data: data, endingAt: endingAt, repeats: repeats, scheduledAt: scheduledAt, tenant: tenant)
        )
    }

    public func delete(scheduleIds: [String]) async throws(Knock.Failure) -> [Knock.Schedule] {
        try await self.contract.v1.schedules.delete(KnockContracts.API.V1.Schedules.Request.Delete(scheduleIds: scheduleIds))
    }
}
