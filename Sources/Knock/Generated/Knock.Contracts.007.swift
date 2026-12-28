public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Knock_Types

extension KnockContracts.API.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Guides: Guides.Interface, Sendable {
        public protocol Interface {
            var messages: KnockContracts.API.V1.Users.Guides.Messages { get }
            var engagements: KnockContracts.API.V1.Users.Guides.Engagements { get }
            func list(
                userId: String,
                channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: KnockContracts.API.V1.Users.Guides.Request.ListQuery
            ) async throws(Knock.Failure) -> Knock.GuidesResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Guides: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Guides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "guides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(KnockContracts.API.V1.Users.Guides.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Users.Guides {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Guides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?
        public var data: String?
        public var type: String?

        public init(tenant: String? = nil, data: String? = nil, type: String? = nil) {
            self.tenant = tenant
            self.data = data
            self.type = type
        }
    }
}
