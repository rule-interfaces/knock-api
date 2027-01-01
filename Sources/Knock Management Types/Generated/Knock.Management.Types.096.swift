public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKey: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var privateKey: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, privateKey: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.privateKey = privateKey
        }
    }
}
