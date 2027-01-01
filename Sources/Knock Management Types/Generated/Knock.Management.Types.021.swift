public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct SourceStatusResponse: Hashable, Sendable, JSON.Coded {
        public var eventsCount: Int64
        public var mappingsCount: Int64
        public var mappingsRequiringCommit: [Knock.Management.SourceStatusResponse.MappingsRequiringCommit]
        public var lastEventReceived: String?

        public init(eventsCount: Int64, mappingsCount: Int64, mappingsRequiringCommit: [Knock.Management.SourceStatusResponse.MappingsRequiringCommit], lastEventReceived: String? = nil) {
            self.eventsCount = eventsCount
            self.mappingsCount = mappingsCount
            self.mappingsRequiringCommit = mappingsRequiringCommit
            self.lastEventReceived = lastEventReceived
        }
    }
}

extension Knock.Management.SourceStatusResponse.MappingsRequiringCommit.ActionType {
    public var description: String { rawValue }
}

extension Knock.Management.SourceStatusResponse.MappingsRequiringCommit.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deleted": .deleted
            case "updated": .updated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "deleted"
        case .updated: "updated"
        case .other(let value): value
        }
    }
}

extension Knock.Management.SourceStatusResponse.MappingsRequiringCommit {
    public enum ActionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflowsTrigger = "workflows_trigger"
    }
}

extension Knock.Management.SourceStatusResponse.MappingsRequiringCommit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case updated
        case other(String)
    }
}

extension Knock.Management.SourceStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingsRequiringCommit: Hashable, Sendable, JSON.Coded {
        public let actionType: Knock.Management.SourceStatusResponse.MappingsRequiringCommit.ActionType
        public var active: Bool
        public var eventType: String
        public var isDeleted: Bool
        public var resourceKey: String
        public var status: Knock.Management.SourceStatusResponse.MappingsRequiringCommit.Status

        public init(active: Bool, eventType: String, isDeleted: Bool, resourceKey: String, status: Knock.Management.SourceStatusResponse.MappingsRequiringCommit.Status) {
            self.active = active
            self.eventType = eventType
            self.isDeleted = isDeleted
            self.resourceKey = resourceKey
            self.status = status
            self.actionType = .workflowsTrigger
        }

        private init(
            actionType: Knock.Management.SourceStatusResponse.MappingsRequiringCommit.ActionType,
            active: Bool,
            eventType: String,
            isDeleted: Bool,
            resourceKey: String,
            status: Knock.Management.SourceStatusResponse.MappingsRequiringCommit.Status
        ) {
            self.actionType = actionType
            self.active = active
            self.eventType = eventType
            self.isDeleted = isDeleted
            self.resourceKey = resourceKey
            self.status = status
        }
    }
}
