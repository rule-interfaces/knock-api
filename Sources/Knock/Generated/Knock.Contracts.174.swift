public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.User {
    public struct Feed: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.User {
    public func feed(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Path.V1.User.Feed { .init(contract: contract, userId: userId, id: id) }
}

extension Knock.Path.V1.User.Feed {
    public func list(
        status: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Status? = nil,
        source: String? = nil,
        tenant: String? = nil,
        hasTenant: Bool? = nil,
        workflowCategories: [String]? = nil,
        archived: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Archived? = nil,
        triggerData: String? = nil,
        locale: String? = nil,
        exclude: String? = nil,
        mode: KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Mode? = nil,
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil,
        insertedAtGt: String? = nil,
        insertedAtGte: String? = nil,
        insertedAtLt: String? = nil,
        insertedAtLte: String? = nil
    ) async throws(Knock.Failure) -> Knock.UserInAppFeedResponse {
        try await self.contract.v1.users.feeds.list(
            userId: self.userId,
            id: self.id,
            KnockContracts.API.V1.Users.Feeds.Request.ListQuery(
                status: status,
                source: source,
                tenant: tenant,
                hasTenant: hasTenant,
                workflowCategories: workflowCategories,
                archived: archived,
                triggerData: triggerData,
                locale: locale,
                exclude: exclude,
                mode: mode,
                after: after,
                before: before,
                pageSize: pageSize,
                insertedAtGt: insertedAtGt,
                insertedAtGte: insertedAtGte,
                insertedAtLt: insertedAtLt,
                insertedAtLte: insertedAtLte
            )
        )
    }
}
