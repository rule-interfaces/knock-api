public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerWorkflowResponse: Hashable, Sendable, JSON.Coded {
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.workflowRunId = workflowRunId
        }
    }
}
