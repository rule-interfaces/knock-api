public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Users.Guides.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Seen: Seen.Interface, Sendable {
        public protocol Interface {
            func mark(userId: String, _ request: KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdRequest) async throws(Knock.Failure) -> Knock.GuideActionResponse
            func mark(
                userId: String,
                messageId: String,
                _ request: KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdMessageId
            ) async throws(Knock.Failure) -> Knock.GuideActionResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Seen: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Guides.Messages.Seen.MarkUserIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "guides/messages/seen"
        HTTP.Body.json(KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdRequest.self)
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Seen.MarkUserIdMessageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "guides/messages"
        \.messageId
        "seen"
        HTTP.Body.json(KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdMessageId.self)
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Seen {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Guides.Messages.Seen.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkUserIdRequest: Hashable, Sendable, JSON.Coded {
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var content: JSON
        public var guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var guideKey: String
        public var guideStepRef: String
        public var data: JSON?
        public var tenant: String?

        public init(
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            content: JSON,
            guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            guideKey: String,
            guideStepRef: String,
            data: JSON? = nil,
            tenant: String? = nil
        ) {
            self.channelId = channelId
            self.content = content
            self.guideId = guideId
            self.guideKey = guideKey
            self.guideStepRef = guideStepRef
            self.data = data
            self.tenant = tenant
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Seen.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkUserIdMessageId: Hashable, Sendable, JSON.Coded {
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var content: JSON
        public var guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var guideKey: String
        public var guideStepRef: String
        public var data: JSON?
        public var tenant: String?

        public init(
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            content: JSON,
            guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            guideKey: String,
            guideStepRef: String,
            data: JSON? = nil,
            tenant: String? = nil
        ) {
            self.channelId = channelId
            self.content = content
            self.guideId = guideId
            self.guideKey = guideKey
            self.guideStepRef = guideStepRef
            self.data = data
            self.tenant = tenant
        }
    }
}
