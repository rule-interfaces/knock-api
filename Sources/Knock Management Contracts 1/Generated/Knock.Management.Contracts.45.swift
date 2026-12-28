public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: KnockManagementContracts1.V1.Feedback.Request.Create) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Feedback.Reply.Create
        }
    }
}

extension KnockManagementContracts1.V1.Feedback: HTTP.Interface {}

extension KnockManagementContracts1.V1.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/feedback"
        HTTP.Body.json(KnockManagementContracts1.V1.Feedback.Request.Create.self)
    }
}

extension KnockManagementContracts1.V1.Feedback {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var context: KnockManagementContracts1.V1.Feedback.Request.Create.Context?

        public init(message: String, context: KnockManagementContracts1.V1.Feedback.Request.Create.Context? = nil) {
            self.message = message
            self.context = context
        }
    }
}

extension KnockManagementContracts1.V1.Feedback {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Feedback.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var feedback: Knock.Management.Feedback

        public init(feedback: Knock.Management.Feedback) {
            self.feedback = feedback
        }
    }
}

extension KnockManagementContracts1.V1.Feedback.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var actual: String?
        public var expected: String?
        public var impact: String?
        public var model: String?
        public var product: String?
        public var task: String?
        public var tool: String?
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            actual: String? = nil,
            expected: String? = nil,
            impact: String? = nil,
            model: String? = nil,
            product: String? = nil,
            task: String? = nil,
            tool: String? = nil,
            type: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.actual = actual
            self.expected = expected
            self.impact = impact
            self.model = model
            self.product = product
            self.task = task
            self.tool = tool
            self.type = type
            self.additional = additional
        }
    }
}
