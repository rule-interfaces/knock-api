public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BroadcastRunResponse: Hashable, Sendable, JSON.Coded {
        public var broadcastRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var requestId: String

        public init(broadcastRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, requestId: String) {
            self.broadcastRunId = broadcastRunId
            self.requestId = requestId
        }
    }
}
