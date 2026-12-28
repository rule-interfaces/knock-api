public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var id: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var avatar: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var name: String?
        public var phoneNumber: String?
        public var timezone: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            typename: String,
            id: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            avatar: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            name: String? = nil,
            phoneNumber: String? = nil,
            timezone: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.typename = typename
            self.id = id
            self.updatedAt = updatedAt
            self.avatar = avatar
            self.createdAt = createdAt
            self.email = email
            self.name = name
            self.phoneNumber = phoneNumber
            self.timezone = timezone
            self.additional = additional
        }
    }
}
