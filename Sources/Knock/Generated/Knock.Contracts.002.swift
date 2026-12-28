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
    public struct Archived: Archived.Interface, Sendable {
        public protocol Interface {
            func mark(userId: String, _ request: KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdRequest) async throws(Knock.Failure) -> Knock.GuideActionResponse
            func delete(userId: String, _ request: KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.Delete) async throws(Knock.Failure) -> Knock.GuideActionResponse
            func mark(
                userId: String,
                messageId: String,
                _ request: KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdMessageId
            ) async throws(Knock.Failure) -> Knock.GuideActionResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived.MarkUserIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "guides/messages/archived"
        HTTP.Body.json(KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdRequest.self)
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "guides/messages/archived"
        HTTP.Body.json(KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.Delete.self)
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived.MarkUserIdMessageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "guides/messages"
        \.messageId
        "archived"
        HTTP.Body.json(KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdMessageId.self)
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkUserIdRequest: Hashable, Sendable, JSON.Coded {
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var guideKey: String
        public var guideStepRef: String
        public var isFinal: Bool?
        public var tenant: String?
        public var unthrottled: Bool?

        public init(
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            guideKey: String,
            guideStepRef: String,
            isFinal: Bool? = nil,
            tenant: String? = nil,
            unthrottled: Bool? = nil
        ) {
            self.channelId = channelId
            self.guideId = guideId
            self.guideKey = guideKey
            self.guideStepRef = guideStepRef
            self.isFinal = isFinal
            self.tenant = tenant
            self.unthrottled = unthrottled
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var guideKey: String
        public var tenant: String?

        public init(guideKey: String, tenant: String? = nil) {
            self.guideKey = guideKey
            self.tenant = tenant
        }
    }
}

extension KnockContracts.API.V1.Users.Guides.Messages.Archived.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkUserIdMessageId: Hashable, Sendable, JSON.Coded {
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var guideKey: String
        public var guideStepRef: String
        public var isFinal: Bool?
        public var tenant: String?
        public var unthrottled: Bool?

        public init(
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            guideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            guideKey: String,
            guideStepRef: String,
            isFinal: Bool? = nil,
            tenant: String? = nil,
            unthrottled: Bool? = nil
        ) {
            self.channelId = channelId
            self.guideId = guideId
            self.guideKey = guideKey
            self.guideStepRef = guideStepRef
            self.isFinal = isFinal
            self.tenant = tenant
            self.unthrottled = unthrottled
        }
    }
}
