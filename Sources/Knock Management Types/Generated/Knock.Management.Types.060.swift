public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSyncRequest: Hashable, Sendable, JSON.Coded {
        public var changeTracking: Knock.Management.WarehouseSyncChangeTracking?
        public var description: String?
        public var mappings: [Knock.Management.WarehouseSyncMapping]?
        public var name: String?
        public var primaryKeyColumn: String?
        public var source: Knock.Management.WarehouseSyncSource?
        public var target: Knock.Management.WarehouseSyncTarget?
        public var targetType: Knock.Management.WarehouseSyncRequest.TargetType?
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var warehouseKey: String?

        public init(
            changeTracking: Knock.Management.WarehouseSyncChangeTracking? = nil,
            description: String? = nil,
            mappings: [Knock.Management.WarehouseSyncMapping]? = nil,
            name: String? = nil,
            primaryKeyColumn: String? = nil,
            source: Knock.Management.WarehouseSyncSource? = nil,
            target: Knock.Management.WarehouseSyncTarget? = nil,
            targetType: Knock.Management.WarehouseSyncRequest.TargetType? = nil,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            warehouseKey: String? = nil
        ) {
            self.changeTracking = changeTracking
            self.description = description
            self.mappings = mappings
            self.name = name
            self.primaryKeyColumn = primaryKeyColumn
            self.source = source
            self.target = target
            self.targetType = targetType
            self.versionId = versionId
            self.warehouseKey = warehouseKey
        }
    }
}

extension Knock.Management.WarehouseSyncRequest.TargetType {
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

extension Knock.Management.WarehouseSyncRequest {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case tenant
        case object
        case staticAudienceMembership
        case subscription
        case other(String)
    }
}
