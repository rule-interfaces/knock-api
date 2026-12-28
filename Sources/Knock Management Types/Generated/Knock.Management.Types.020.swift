public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var customImageUrl: String?
        public var description: String?
        public var environmentSettings: [String: Knock.Management.SourceRequest.EnvironmentSettings]?
        public var preconfiguredProvider: String?

        public init(
            name: String,
            customImageUrl: String? = nil,
            description: String? = nil,
            environmentSettings: [String: Knock.Management.SourceRequest.EnvironmentSettings]? = nil,
            preconfiguredProvider: String? = nil
        ) {
            self.name = name
            self.customImageUrl = customImageUrl
            self.description = description
            self.environmentSettings = environmentSettings
            self.preconfiguredProvider = preconfiguredProvider
        }
    }
}

extension Knock.Management.SourceRequest.EnvironmentSettings.Mappings.ActionType {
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

extension Knock.Management.SourceRequest.EnvironmentSettings.Mappings {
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

extension Knock.Management.SourceRequest.EnvironmentSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mappings: Hashable, Sendable, JSON.Coded {
        public var actionType: Knock.Management.SourceRequest.EnvironmentSettings.Mappings.ActionType
        public var eventType: String
        public var actionParameters: JSON?
        public var active: Bool?
        public var isDeleted: Bool?

        public init(actionType: Knock.Management.SourceRequest.EnvironmentSettings.Mappings.ActionType, eventType: String, actionParameters: JSON? = nil, active: Bool? = nil, isDeleted: Bool? = nil) {
            self.actionType = actionType
            self.eventType = eventType
            self.actionParameters = actionParameters
            self.active = active
            self.isDeleted = isDeleted
        }
    }
}

extension Knock.Management.SourceRequest.EnvironmentSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var enforceVerification: Bool?
        public var eventTypePath: String?
        public var idempotencyKeyPath: String?
        public var preprocessScript: Knock.Management.SourcePreprocessScript?
        public var timestampPath: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            enforceVerification: Bool? = nil,
            eventTypePath: String? = nil,
            idempotencyKeyPath: String? = nil,
            preprocessScript: Knock.Management.SourcePreprocessScript? = nil,
            timestampPath: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.enforceVerification = enforceVerification
            self.eventTypePath = eventTypePath
            self.idempotencyKeyPath = idempotencyKeyPath
            self.preprocessScript = preprocessScript
            self.timestampPath = timestampPath
            self.additional = additional
        }
    }
}

extension Knock.Management.SourceRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentSettings: Hashable, Sendable, JSON.Coded {
        public var mappings: [Knock.Management.SourceRequest.EnvironmentSettings.Mappings]?
        public var settings: Knock.Management.SourceRequest.EnvironmentSettings.Settings?

        public init(mappings: [Knock.Management.SourceRequest.EnvironmentSettings.Mappings]? = nil, settings: Knock.Management.SourceRequest.EnvironmentSettings.Settings? = nil) {
            self.mappings = mappings
            self.settings = settings
        }
    }
}
