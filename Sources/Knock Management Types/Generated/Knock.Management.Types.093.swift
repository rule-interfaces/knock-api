public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberUser: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var avatarUrl: String?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: Coder::Coder.Text<Email::Email.Address>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            avatarUrl: String? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.email = email
            self.id = id
            self.updatedAt = updatedAt
            self.avatarUrl = avatarUrl
            self.name = name
        }
    }
}
