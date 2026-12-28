public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct SourceEvent: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var lastReceivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(event: String, lastReceivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.event = event
            self.lastReceivedAt = lastReceivedAt
        }
    }
}
