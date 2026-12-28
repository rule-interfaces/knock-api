public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceEventActionMapping: Hashable, Sendable, JSON.Coded {
        public var actionType: Knock.Management.SourceEventActionMapping.ActionType
        public var active: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventType: String
        public var isDeleted: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actionParameters: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            actionType: Knock.Management.SourceEventActionMapping.ActionType,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: String,
            isDeleted: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actionParameters: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.actionType = actionType
            self.active = active
            self.createdAt = createdAt
            self.eventType = eventType
            self.isDeleted = isDeleted
            self.updatedAt = updatedAt
            self.actionParameters = actionParameters
            self.id = id
        }
    }
}

extension Knock.Management.SourceEventActionMapping.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflows_trigger": .workflowsTrigger
            case "users_identify": .usersIdentify
            case "users_delete": .usersDelete
            case "objects_set": .objectsSet
            case "objects_delete": .objectsDelete
            case "objects_subscribe": .objectsSubscribe
            case "objects_unsubscribe": .objectsUnsubscribe
            case "tenants_set": .tenantsSet
            case "tenants_delete": .tenantsDelete
            case "audiences_add_member": .audiencesAddMember
            case "audiences_remove_member": .audiencesRemoveMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflowsTrigger: "workflows_trigger"
        case .usersIdentify: "users_identify"
        case .usersDelete: "users_delete"
        case .objectsSet: "objects_set"
        case .objectsDelete: "objects_delete"
        case .objectsSubscribe: "objects_subscribe"
        case .objectsUnsubscribe: "objects_unsubscribe"
        case .tenantsSet: "tenants_set"
        case .tenantsDelete: "tenants_delete"
        case .audiencesAddMember: "audiences_add_member"
        case .audiencesRemoveMember: "audiences_remove_member"
        case .other(let value): value
        }
    }
}

extension Knock.Management.SourceEventActionMapping {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflowsTrigger
        case usersIdentify
        case usersDelete
        case objectsSet
        case objectsDelete
        case objectsSubscribe
        case objectsUnsubscribe
        case tenantsSet
        case tenantsDelete
        case audiencesAddMember
        case audiencesRemoveMember
        case other(String)
    }
}
