public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Member: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var role: Knock.Management.Member.Role
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Knock.Management.MemberUser

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            role: Knock.Management.Member.Role,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: Knock.Management.MemberUser
        ) {
            self.createdAt = createdAt
            self.id = id
            self.role = role
            self.updatedAt = updatedAt
            self.user = user
        }
    }
}

extension Knock.Management.Member.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "admin": .admin
            case "member": .member
            case "production_only_member": .productionOnlyMember
            case "billing": .billing
            case "support": .support
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .admin: "admin"
        case .member: "member"
        case .productionOnlyMember: "production_only_member"
        case .billing: "billing"
        case .support: "support"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Member {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case member
        case productionOnlyMember
        case billing
        case support
        case other(String)
    }
}
