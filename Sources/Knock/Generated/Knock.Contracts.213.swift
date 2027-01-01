public import Knock_Types

extension Knock.Path.V1.Audience {
    public struct Members: Sendable {
        package let contract: KnockContracts.API
        package let key: String
    }
}

extension Knock.Path.V1.Audience {
    public var members: Knock.Path.V1.Audience.Members { .init(contract: contract, key: key) }
}

extension Knock.Path.V1.Audience.Members {
    public func list(after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListAudienceMembersResponse {
        try await self.contract.v1.audiences.members.list(key: self.key, KnockContracts.API.V1.Audiences.Members.Request.ListQuery(after: after, before: before, pageSize: pageSize))
    }

    public func add(members: [Knock.AudienceMemberRequest], createAudience: Bool? = nil) async throws(Knock.Failure) {
        try await self.contract.v1.audiences.members.add(
            key: self.key,
            KnockContracts.API.V1.Audiences.Members.Request.AddQuery(createAudience: createAudience),
            KnockContracts.API.V1.Audiences.Members.Request.Add(members: members)
        )
    }

    public func remove(members: [Knock.AudienceMemberRequest]) async throws(Knock.Failure) {
        try await self.contract.v1.audiences.members.remove(key: self.key, KnockContracts.API.V1.Audiences.Members.Request.Remove(members: members))
    }
}
