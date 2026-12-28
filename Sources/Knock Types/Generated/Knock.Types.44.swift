public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var engagementStatuses: [Knock.Message.EngagementStatuses]
        public var id: String
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recipient: Knock.RecipientReference
        public var source: Knock.Message.Source
        public var status: Knock.Message.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actors: [Knock.RecipientReference]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var channel: Knock.Message.Channel?
        public var clickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: JSON?
        public var interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipientSnapshot: Knock.Message.RecipientSnapshot?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: String?
        public var workflow: String?

        @inline(never)
        public init(
            typename: String,
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            engagementStatuses: [Knock.Message.EngagementStatuses],
            id: String,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recipient: Knock.RecipientReference,
            source: Knock.Message.Source,
            status: Knock.Message.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actors: [Knock.RecipientReference]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            channel: Knock.Message.Channel? = nil,
            clickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            data: JSON? = nil,
            interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipientSnapshot: Knock.Message.RecipientSnapshot? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenant: String? = nil,
            workflow: String? = nil
        ) {
            self.typename = typename
            self.channelId = channelId
            self.engagementStatuses = engagementStatuses
            self.id = id
            self.insertedAt = insertedAt
            self.recipient = recipient
            self.source = source
            self.status = status
            self.updatedAt = updatedAt
            self.actors = actors
            self.archivedAt = archivedAt
            self.channel = channel
            self.clickedAt = clickedAt
            self.data = data
            self.interactedAt = interactedAt
            self.linkClickedAt = linkClickedAt
            self.metadata = metadata
            self.readAt = readAt
            self.recipientSnapshot = recipientSnapshot
            self.scheduledAt = scheduledAt
            self.seenAt = seenAt
            self.tenant = tenant
            self.workflow = workflow
        }
    }
}

extension Knock.Message.Channel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "in_app": .inApp
            case "in_app_feed": .inAppFeed
            case "in_app_guide": .inAppGuide
            case "sms": .sms
            case "push": .push
            case "chat": .chat
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .inApp: "in_app"
        case .inAppFeed: "in_app_feed"
        case .inAppGuide: "in_app_guide"
        case .sms: "sms"
        case .push: "push"
        case .chat: "chat"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension Knock.Message.Channel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case inApp
        case inAppFeed
        case inAppGuide
        case sms
        case push
        case chat
        case http
        case other(String)
    }
}

extension Knock.Message.EngagementStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "seen": .seen
            case "read": .read
            case "interacted": .interacted
            case "link_clicked": .linkClicked
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seen: "seen"
        case .read: "read"
        case .interacted: "interacted"
        case .linkClicked: "link_clicked"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Knock.Message.Source.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "broadcast": .broadcast
            case "workflow": .workflow
            case "guide": .guide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .broadcast: "broadcast"
        case .workflow: "workflow"
        case .guide: "guide"
        case .other(let value): value
        }
    }
}

extension Knock.Message.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchPath: Hashable, Sendable, JSON.Coded {
        public var branchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var stepRef: String
        public var stepType: String

        public init(branchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, stepRef: String, stepType: String) {
            self.branchId = branchId
            self.stepRef = stepRef
            self.stepType = stepType
        }
    }
}

extension Knock.Message.Source {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broadcast
        case workflow
        case guide
        case other(String)
    }
}

extension Knock.Message.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "sent": .sent
            case "delivered": .delivered
            case "delivery_attempted": .deliveryAttempted
            case "undelivered": .undelivered
            case "not_sent": .notSent
            case "bounced": .bounced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .sent: "sent"
        case .delivered: "delivered"
        case .deliveryAttempted: "delivery_attempted"
        case .undelivered: "undelivered"
        case .notSent: "not_sent"
        case .bounced: "bounced"
        case .other(let value): value
        }
    }
}

extension Knock.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var provider: String
        public var type: Knock.Message.Channel.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            provider: String,
            type: Knock.Message.Channel.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.provider = provider
            self.type = type
            self.updatedAt = updatedAt
            self.key = key
            self.name = name
        }
    }
}

extension Knock.Message {
    public enum EngagementStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seen
        case read
        case interacted
        case linkClicked
        case archived
        case other(String)
    }
}

extension Knock.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientSnapshot: Hashable, Sendable, JSON.Coded {
        public var channelId: String?
        public var email: String?
        public var name: String?
        public var userId: String?
        public var viaIncomingWebhook: Bool?

        public init(channelId: String? = nil, email: String? = nil, name: String? = nil, userId: String? = nil, viaIncomingWebhook: Bool? = nil) {
            self.channelId = channelId
            self.email = email
            self.name = name
            self.userId = userId
            self.viaIncomingWebhook = viaIncomingWebhook
        }
    }
}

extension Knock.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var categories: [String]
        public var key: String
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var branchPath: [Knock.Message.Source.BranchPath]?
        public var stepRef: String?
        public var type: Knock.Message.Source.TypeValue?
        public var workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            typename: String,
            categories: [String],
            key: String,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            branchPath: [Knock.Message.Source.BranchPath]? = nil,
            stepRef: String? = nil,
            type: Knock.Message.Source.TypeValue? = nil,
            workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.typename = typename
            self.categories = categories
            self.key = key
            self.versionId = versionId
            self.branchPath = branchPath
            self.stepRef = stepRef
            self.type = type
            self.workflowRecipientRunId = workflowRecipientRunId
            self.workflowRunId = workflowRunId
        }
    }
}

extension Knock.Message {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case deliveryAttempted
        case undelivered
        case notSent
        case bounced
        case other(String)
    }
}
