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

extension KnockManagementContracts1.V1.Guides {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                guideKey: String,
                _ query: KnockManagementContracts1.V1.Guides.Validate.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.Guides.Validate.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Guides.Validate.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Validate: HTTP.Interface {}

extension KnockManagementContracts1.V1.Guides.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/guides"
        \.guideKey
        "validate"
        HTTP.Query.form(KnockManagementContracts1.V1.Guides.Validate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Guides.Validate.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.Guides.Validate {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Guides.Validate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var guide: Knock.Management.GuideRequest

        public init(guide: Knock.Management.GuideRequest) {
            self.guide = guide
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Validate {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Guides.Validate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var guide: Knock.Management.Guide

        public init(guide: Knock.Management.Guide) {
            self.guide = guide
        }
    }
}
