public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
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

extension KnockContracts.API.V1.Channels.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func update(
                channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                action: String,
                _ request: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update
            ) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Channels.Messages.Bulk: HTTP.Interface {}

extension KnockContracts.API.V1.Channels.Messages.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/channels"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "messages/bulk"
        \.action
        HTTP.Body.json(KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.self)
    }
}

extension KnockContracts.API.V1.Channels.Messages.Bulk {
    public enum Request {}
}

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var archived: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.Archived?
        public var deliveryStatus: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.DeliveryStatus?
        public var engagementStatus: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.EngagementStatus?
        public var hasTenant: Bool?
        public var newerThan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var olderThan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipientIds: [String]?
        public var tenants: [String]?
        public var triggerData: String?
        public var workflows: [String]?

        public init(
            archived: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.Archived? = nil,
            deliveryStatus: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.DeliveryStatus? = nil,
            engagementStatus: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.EngagementStatus? = nil,
            hasTenant: Bool? = nil,
            newerThan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            olderThan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipientIds: [String]? = nil,
            tenants: [String]? = nil,
            triggerData: String? = nil,
            workflows: [String]? = nil
        ) {
            self.archived = archived
            self.deliveryStatus = deliveryStatus
            self.engagementStatus = engagementStatus
            self.hasTenant = hasTenant
            self.newerThan = newerThan
            self.olderThan = olderThan
            self.recipientIds = recipientIds
            self.tenants = tenants
            self.triggerData = triggerData
            self.workflows = workflows
        }
    }
}

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.Archived {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclude": .exclude
            case "include": .include
            case "only": .only
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclude: "exclude"
        case .include: "include"
        case .only: "only"
        case .other(let value): value
        }
    }
}

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.DeliveryStatus {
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

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.EngagementStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "seen": .seen
            case "unseen": .unseen
            case "read": .read
            case "unread": .unread
            case "archived": .archived
            case "unarchived": .unarchived
            case "link_clicked": .linkClicked
            case "interacted": .interacted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seen: "seen"
        case .unseen: "unseen"
        case .read: "read"
        case .unread: "unread"
        case .archived: "archived"
        case .unarchived: "unarchived"
        case .linkClicked: "link_clicked"
        case .interacted: "interacted"
        case .other(let value): value
        }
    }
}

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update {
    public enum Archived: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclude
        case include
        case only
        case other(String)
    }
}

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update {
    public enum EngagementStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seen
        case unseen
        case read
        case unread
        case archived
        case unarchived
        case linkClicked
        case interacted
        case other(String)
    }
}
