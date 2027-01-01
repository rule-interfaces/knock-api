public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Guides {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func get(guideKey: String, _ query: KnockManagementContracts1.V1.Guides.Analytics.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.GuideAnalytics
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Analytics: HTTP.Interface {}

extension KnockManagementContracts1.V1.Guides.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/guides"
        \.guideKey
        "analytics"
        HTTP.Query.form(KnockManagementContracts1.V1.Guides.Analytics.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Guides.Analytics {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Guides.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(environment: String? = nil, branch: String? = nil, startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.environment = environment
            self.branch = branch
            self.startingAt = startingAt
            self.endingAt = endingAt
        }
    }
}
