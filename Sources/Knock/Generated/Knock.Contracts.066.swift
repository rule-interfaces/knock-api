public import Coder
import Coder_Macros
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

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var interacted: KnockContracts.API.V1.Messages.Interacted { get }
            var events: KnockContracts.API.V1.Messages.Events { get }
            var content: KnockContracts.API.V1.Messages.Content { get }
            var activities: KnockContracts.API.V1.Messages.Activities { get }
            var batch: KnockContracts.API.V1.Messages.Batch { get }
            var seen: KnockContracts.API.V1.Messages.Seen { get }
            var archived: KnockContracts.API.V1.Messages.Archived { get }
            var unread: KnockContracts.API.V1.Messages.Unread { get }
            var unseen: KnockContracts.API.V1.Messages.Unseen { get }
            var read: KnockContracts.API.V1.Messages.Read { get }
            var deliveryLogs: KnockContracts.API.V1.Messages.DeliveryLogs { get }
            var unarchived: KnockContracts.API.V1.Messages.Unarchived { get }
            func list(_ query: KnockContracts.API.V1.Messages.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListMessagesResponse
            func get(messageId: String) async throws(Knock.Failure) -> Knock.Message
        }
    }
}

extension KnockContracts.API.V1.Messages: HTTP.Interface {}

extension KnockContracts.API.V1.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/messages"
        HTTP.Query.form(KnockContracts.API.V1.Messages.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/messages"
        \.messageId
    }
}

extension KnockContracts.API.V1.Messages {
    public enum Request {}
}

extension KnockContracts.API.V1.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var pageSize: Int64?
        public var tenant: String?
        public var channelId: String?
        public var status: [KnockContracts.API.V1.Messages.Request.ListQuery.Status]?
        public var engagementStatus: [KnockContracts.API.V1.Messages.Request.ListQuery.EngagementStatus]?
        public var messageIds: [String]?
        public var workflowCategories: [String]?
        public var source: String?
        public var workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var triggerData: String?
        @Named("inserted_at.gt")
        public var insertedAtGt: String?
        @Named("inserted_at.gte")
        public var insertedAtGte: String?
        @Named("inserted_at.lt")
        public var insertedAtLt: String?
        @Named("inserted_at.lte")
        public var insertedAtLte: String?

        public init(
            after: String? = nil,
            before: String? = nil,
            pageSize: Int64? = nil,
            tenant: String? = nil,
            channelId: String? = nil,
            status: [KnockContracts.API.V1.Messages.Request.ListQuery.Status]? = nil,
            engagementStatus: [KnockContracts.API.V1.Messages.Request.ListQuery.EngagementStatus]? = nil,
            messageIds: [String]? = nil,
            workflowCategories: [String]? = nil,
            source: String? = nil,
            workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            triggerData: String? = nil,
            insertedAtGt: String? = nil,
            insertedAtGte: String? = nil,
            insertedAtLt: String? = nil,
            insertedAtLte: String? = nil
        ) {
            self.after = after
            self.before = before
            self.pageSize = pageSize
            self.tenant = tenant
            self.channelId = channelId
            self.status = status
            self.engagementStatus = engagementStatus
            self.messageIds = messageIds
            self.workflowCategories = workflowCategories
            self.source = source
            self.workflowRunId = workflowRunId
            self.workflowRecipientRunId = workflowRecipientRunId
            self.triggerData = triggerData
            self.insertedAtGt = insertedAtGt
            self.insertedAtGte = insertedAtGte
            self.insertedAtLt = insertedAtLt
            self.insertedAtLte = insertedAtLte
        }
    }
}

extension KnockContracts.API.V1.Messages.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Messages.Request.ListQuery.EngagementStatus {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Messages.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case deliveryAttempted = "delivery_attempted"
        case undelivered
        case notSent = "not_sent"
        case bounced
    }
}

extension KnockContracts.API.V1.Messages.Request.ListQuery {
    public enum EngagementStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case seen
        case unseen
        case read
        case unread
        case archived
        case unarchived
        case linkClicked = "link_clicked"
        case interacted
    }
}
