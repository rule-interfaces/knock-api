public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var color: String?
        public var description: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, color: String? = nil, description: String? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.updatedAt = updatedAt
            self.color = color
            self.description = description
        }
    }
}
