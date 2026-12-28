public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudienceMember: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Knock.User
        public var userId: String
        public var tenant: String?

        public init(typename: String, addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: Knock.User, userId: String, tenant: String? = nil) {
            self.typename = typename
            self.addedAt = addedAt
            self.user = user
            self.userId = userId
            self.tenant = tenant
        }
    }
}
