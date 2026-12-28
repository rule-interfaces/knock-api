public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archived: Archived.Interface, Sendable {
        public protocol Interface {
            func mark(messageId: String) async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Archived.Reply.Mark
            func delete(messageId: String) async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Archived.Reply.Delete
        }
    }
}

extension KnockContracts.API.V1.Messages.Archived: HTTP.Interface {}

extension KnockContracts.API.V1.Messages.Archived.Mark: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/messages"
        \.messageId
        "archived"
    }
}

extension KnockContracts.API.V1.Messages.Archived.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/messages"
        \.messageId
        "archived"
    }
}

extension KnockContracts.API.V1.Messages.Archived {
    public enum Reply {}
}

extension KnockContracts.API.V1.Messages.Archived.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mark: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var engagementStatuses: [KnockContracts.API.V1.Messages.Archived.Reply.Mark.EngagementStatuses]
        public var id: String
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recipient: Knock.RecipientReference
        public var source: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source
        public var status: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actors: [Knock.RecipientReference]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var channel: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel?
        public var clickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: JSON?
        public var interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipientSnapshot: KnockContracts.API.V1.Messages.Archived.Reply.Mark.RecipientSnapshot?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: String?
        public var workflow: String?

        @inline(never)
        public init(
            typename: String,
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            engagementStatuses: [KnockContracts.API.V1.Messages.Archived.Reply.Mark.EngagementStatuses],
            id: String,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recipient: Knock.RecipientReference,
            source: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source,
            status: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actors: [Knock.RecipientReference]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            channel: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel? = nil,
            clickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            data: JSON? = nil,
            interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipientSnapshot: KnockContracts.API.V1.Messages.Archived.Reply.Mark.RecipientSnapshot? = nil,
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

extension KnockContracts.API.V1.Messages.Archived.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var engagementStatuses: [KnockContracts.API.V1.Messages.Archived.Reply.Delete.EngagementStatuses]
        public var id: String
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recipient: Knock.RecipientReference
        public var source: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source
        public var status: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actors: [Knock.RecipientReference]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var channel: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel?
        public var clickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: JSON?
        public var interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipientSnapshot: KnockContracts.API.V1.Messages.Archived.Reply.Delete.RecipientSnapshot?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: String?
        public var workflow: String?

        @inline(never)
        public init(
            typename: String,
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            engagementStatuses: [KnockContracts.API.V1.Messages.Archived.Reply.Delete.EngagementStatuses],
            id: String,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recipient: Knock.RecipientReference,
            source: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source,
            status: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actors: [Knock.RecipientReference]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            channel: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel? = nil,
            clickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            data: JSON? = nil,
            interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipientSnapshot: KnockContracts.API.V1.Messages.Archived.Reply.Delete.RecipientSnapshot? = nil,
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel.TypeValue {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.EngagementStatuses {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.TypeValue {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broadcast
        case workflow
        case guide
        case other(String)
    }
}

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark.Status {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var provider: String
        public var type: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            provider: String,
            type: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel.TypeValue,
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark {
    public enum EngagementStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seen
        case read
        case interacted
        case linkClicked
        case archived
        case other(String)
    }
}

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var categories: [String]
        public var key: String
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var branchPath: [KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.BranchPath]?
        public var stepRef: String?
        public var type: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.TypeValue?
        public var workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            typename: String,
            categories: [String],
            key: String,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            branchPath: [KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.BranchPath]? = nil,
            stepRef: String? = nil,
            type: KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.TypeValue? = nil,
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Mark {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel.TypeValue {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.EngagementStatuses {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.TypeValue {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broadcast
        case workflow
        case guide
        case other(String)
    }
}

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete.Status {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var provider: String
        public var type: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            provider: String,
            type: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel.TypeValue,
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete {
    public enum EngagementStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seen
        case read
        case interacted
        case linkClicked
        case archived
        case other(String)
    }
}

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete {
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var categories: [String]
        public var key: String
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var branchPath: [KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.BranchPath]?
        public var stepRef: String?
        public var type: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.TypeValue?
        public var workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            typename: String,
            categories: [String],
            key: String,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            branchPath: [KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.BranchPath]? = nil,
            stepRef: String? = nil,
            type: KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.TypeValue? = nil,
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

extension KnockContracts.API.V1.Messages.Archived.Reply.Delete {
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
