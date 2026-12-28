public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineIdentifyUserRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String?
        public var name: String?

        public init(id: String, email: String? = nil, name: String? = nil) {
            self.id = id
            self.email = email
            self.name = name
        }
    }
}

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunWorkflowResponse: Hashable, Sendable, JSON.Coded {
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.workflowRunId = workflowRunId
        }
    }
}
