public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Goals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func attach(
                goalKey: String,
                resourceType: String,
                resourceKey: String,
                _ query: KnockManagementContracts1.V1.Goals.Attachments.Request.AttachQuery,
                _ request: KnockManagementContracts1.V1.Goals.Attachments.Request.Attach
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Attachments.Reply.Attach
            func detach(
                goalKey: String,
                resourceType: String,
                resourceKey: String,
                _ query: KnockManagementContracts1.V1.Goals.Attachments.Request.DetachQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Attachments.Reply.Detach
            func list(
                goalKey: String,
                _ query: KnockManagementContracts1.V1.Goals.Attachments.Request.ListQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Attachments.Reply.List
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments: HTTP.Interface {}

extension KnockManagementContracts1.V1.Goals.Attachments.Attach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/goals"
        \.goalKey
        "attachments"
        \.resourceType
        \.resourceKey
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Attachments.Request.AttachQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Goals.Attachments.Request.Attach.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.Detach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/goals"
        \.goalKey
        "attachments"
        \.resourceType
        \.resourceKey
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Attachments.Request.DetachQuery.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/goals"
        \.goalKey
        "attachments"
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Attachments.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Goals.Attachments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AttachQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attach: Hashable, Sendable, JSON.Coded {
        public var attachment: Knock.Management.GoalAttachmentRequest

        public init(attachment: Knock.Management.GoalAttachmentRequest) {
            self.attachment = attachment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DetachQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Goals.Attachments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attach: Hashable, Sendable, JSON.Coded {
        public var attachment: Knock.Management.GoalResourceAttachment

        public init(attachment: Knock.Management.GoalResourceAttachment) {
            self.attachment = attachment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detach: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Attachments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var attachments: [Knock.Management.GoalResourceAttachment]

        public init(attachments: [Knock.Management.GoalResourceAttachment]) {
            self.attachments = attachments
        }
    }
}
