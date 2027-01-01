public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSync: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var environment: String
        public var frequencyMinutes: Int64
        public var hasUnpublishedChanges: Bool
        public var key: String
        public var mappings: [Knock.Management.WarehouseSyncMapping]
        public var name: String
        public var sha: String
        public var status: Knock.Management.WarehouseSync.Status
        public var targetType: Knock.Management.WarehouseSync.TargetType
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var warehouseKey: String
        public var changeTracking: Knock.Management.WarehouseSyncChangeTracking?
        public var description: String?
        public var lastFailure: Knock.Management.WarehouseSync.LastFailure?
        public var lastPublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var primaryKeyColumn: String?
        public var publishError: String?
        public var source: Knock.Management.WarehouseSyncSource?
        public var target: Knock.Management.WarehouseSyncTarget?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            environment: String,
            frequencyMinutes: Int64,
            hasUnpublishedChanges: Bool,
            key: String,
            mappings: [Knock.Management.WarehouseSyncMapping],
            name: String,
            sha: String,
            status: Knock.Management.WarehouseSync.Status,
            targetType: Knock.Management.WarehouseSync.TargetType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            warehouseKey: String,
            changeTracking: Knock.Management.WarehouseSyncChangeTracking? = nil,
            description: String? = nil,
            lastFailure: Knock.Management.WarehouseSync.LastFailure? = nil,
            lastPublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            primaryKeyColumn: String? = nil,
            publishError: String? = nil,
            source: Knock.Management.WarehouseSyncSource? = nil,
            target: Knock.Management.WarehouseSyncTarget? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.environment = environment
            self.frequencyMinutes = frequencyMinutes
            self.hasUnpublishedChanges = hasUnpublishedChanges
            self.key = key
            self.mappings = mappings
            self.name = name
            self.sha = sha
            self.status = status
            self.targetType = targetType
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.warehouseKey = warehouseKey
            self.changeTracking = changeTracking
            self.description = description
            self.lastFailure = lastFailure
            self.lastPublishedAt = lastPublishedAt
            self.primaryKeyColumn = primaryKeyColumn
            self.publishError = publishError
            self.source = source
            self.target = target
        }
    }
}

extension Knock.Management.WarehouseSync.LastFailure.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extract": .extract
            case "load": .load
            case "apply": .apply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extract: "extract"
        case .load: "load"
        case .apply: "apply"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSync.LastFailure {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extract
        case load
        case apply
        case other(String)
    }
}

extension Knock.Management.WarehouseSync.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "publishing": .publishing
            case "delivery_failed": .deliveryFailed
            case "paused": .paused
            case "needs_attention": .needsAttention
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .publishing: "publishing"
        case .deliveryFailed: "delivery_failed"
        case .paused: "paused"
        case .needsAttention: "needs_attention"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSync.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "tenant": .tenant
            case "object": .object
            case "static_audience_membership": .staticAudienceMembership
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .tenant: "tenant"
        case .object: "object"
        case .staticAudienceMembership: "static_audience_membership"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastFailure: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var stage: Knock.Management.WarehouseSync.LastFailure.Stage?

        public init(message: String? = nil, stage: Knock.Management.WarehouseSync.LastFailure.Stage? = nil) {
            self.message = message
            self.stage = stage
        }
    }
}

extension Knock.Management.WarehouseSync {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case publishing
        case deliveryFailed
        case paused
        case needsAttention
        case live
        case other(String)
    }
}

extension Knock.Management.WarehouseSync {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case tenant
        case object
        case staticAudienceMembership
        case subscription
        case other(String)
    }
}
