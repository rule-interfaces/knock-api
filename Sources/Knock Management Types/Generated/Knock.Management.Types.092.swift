public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct AuditLog: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resource: Knock.Management.AuditLog.Resource
        public var actor: Knock.Management.AuditLog.Actor?
        public var agentSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var environment: String?
        public var ipAddress: String?
        public var location: Knock.Management.AuditLog.Location?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: String?
        public var requestSource: Knock.Management.AuditLog.RequestSource?

        public init(
            action: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resource: Knock.Management.AuditLog.Resource,
            actor: Knock.Management.AuditLog.Actor? = nil,
            agentSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            environment: String? = nil,
            ipAddress: String? = nil,
            location: Knock.Management.AuditLog.Location? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: String? = nil,
            requestSource: Knock.Management.AuditLog.RequestSource? = nil
        ) {
            self.action = action
            self.id = id
            self.insertedAt = insertedAt
            self.resource = resource
            self.actor = actor
            self.agentSessionId = agentSessionId
            self.environment = environment
            self.ipAddress = ipAddress
            self.location = location
            self.projectId = projectId
            self.requestId = requestId
            self.requestSource = requestSource
        }
    }
}

extension Knock.Management.AuditLog.RequestSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dashboard": .dashboard
            case "mapi": .mapi
            case "agent": .agent
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dashboard: "dashboard"
        case .mapi: "mapi"
        case .agent: "agent"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension Knock.Management.AuditLog.Resource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "account_user": .accountUser
            case "api_key": .apiKey
            case "asset": .asset
            case "audience": .audience
            case "broadcast": .broadcast
            case "channel": .channel
            case "channel_group": .channelGroup
            case "email_layout": .emailLayout
            case "environment": .environment
            case "environment_defaults": .environmentDefaults
            case "event_action_mapping": .eventActionMapping
            case "external_audience": .externalAudience
            case "goal": .goal
            case "guide": .guide
            case "guide_group": .guideGroup
            case "invite": .invite
            case "member": .member
            case "message_type": .messageType
            case "object": .object
            case "partial": .partial
            case "permission_group": .permissionGroup
            case "preference_category": .preferenceCategory
            case "preference_center": .preferenceCenter
            case "preference_center_domain": .preferenceCenterDomain
            case "reusable_request": .reusableRequest
            case "service_token": .serviceToken
            case "signing_key": .signingKey
            case "source": .source
            case "subscription": .subscription
            case "tag": .tag
            case "translation": .translation
            case "user": .user
            case "variable": .variable
            case "view": .view
            case "warehouse": .warehouse
            case "webhook": .webhook
            case "workflow": .workflow
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .accountUser: "account_user"
        case .apiKey: "api_key"
        case .asset: "asset"
        case .audience: "audience"
        case .broadcast: "broadcast"
        case .channel: "channel"
        case .channelGroup: "channel_group"
        case .emailLayout: "email_layout"
        case .environment: "environment"
        case .environmentDefaults: "environment_defaults"
        case .eventActionMapping: "event_action_mapping"
        case .externalAudience: "external_audience"
        case .goal: "goal"
        case .guide: "guide"
        case .guideGroup: "guide_group"
        case .invite: "invite"
        case .member: "member"
        case .messageType: "message_type"
        case .object: "object"
        case .partial: "partial"
        case .permissionGroup: "permission_group"
        case .preferenceCategory: "preference_category"
        case .preferenceCenter: "preference_center"
        case .preferenceCenterDomain: "preference_center_domain"
        case .reusableRequest: "reusable_request"
        case .serviceToken: "service_token"
        case .signingKey: "signing_key"
        case .source: "source"
        case .subscription: "subscription"
        case .tag: "tag"
        case .translation: "translation"
        case .user: "user"
        case .variable: "variable"
        case .view: "view"
        case .warehouse: "warehouse"
        case .webhook: "webhook"
        case .workflow: "workflow"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Knock.Management.AuditLog.Resource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case accountUser
        case apiKey
        case asset
        case audience
        case broadcast
        case channel
        case channelGroup
        case emailLayout
        case environment
        case environmentDefaults
        case eventActionMapping
        case externalAudience
        case goal
        case guide
        case guideGroup
        case invite
        case member
        case messageType
        case object
        case partial
        case permissionGroup
        case preferenceCategory
        case preferenceCenter
        case preferenceCenterDomain
        case reusableRequest
        case serviceToken
        case signingKey
        case source
        case subscription
        case tag
        case translation
        case user
        case variable
        case view
        case warehouse
        case webhook
        case workflow
        case unknown
        case other(String)
    }
}

extension Knock.Management.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String?

        public init(email: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String? = nil) {
            self.email = email
            self.id = id
            self.name = name
        }
    }
}

extension Knock.Management.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryCode: String?
        public var regionCode: String?

        public init(city: String? = nil, countryCode: String? = nil, regionCode: String? = nil) {
            self.city = city
            self.countryCode = countryCode
            self.regionCode = regionCode
        }
    }
}

extension Knock.Management.AuditLog {
    public enum RequestSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashboard
        case mapi
        case agent
        case integration
        case other(String)
    }
}

extension Knock.Management.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Knock.Management.AuditLog.Resource.TypeValue
        public var identifier: String?

        public init(id: String, type: Knock.Management.AuditLog.Resource.TypeValue, identifier: String? = nil) {
            self.id = id
            self.type = type
            self.identifier = identifier
        }
    }
}
