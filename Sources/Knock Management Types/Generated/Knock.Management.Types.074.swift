public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventTypes: [String]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var description: String?
        public var secretKey: String?

        public init(
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventTypes: [String],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            description: String? = nil,
            secretKey: String? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.eventTypes = eventTypes
            self.id = id
            self.updatedAt = updatedAt
            self.url = url
            self.description = description
            self.secretKey = secretKey
        }
    }
}
