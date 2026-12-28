public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceEventTrigger: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public let eventType: Knock.Management.SourceEventTrigger.EventType
        public let type: Knock.Management.SourceEventTrigger.TypeValue
        public var integrationSourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var integrationSourceKey: String?
        public var triggerParameters: Knock.Management.TriggerParameters?

        public init(
            eventName: String,
            integrationSourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            integrationSourceKey: String? = nil,
            triggerParameters: Knock.Management.TriggerParameters? = nil
        ) {
            self.eventName = eventName
            self.integrationSourceId = integrationSourceId
            self.integrationSourceKey = integrationSourceKey
            self.triggerParameters = triggerParameters
            self.eventType = .track
            self.type = .sourceEvent
        }

        private init(
            eventName: String,
            eventType: Knock.Management.SourceEventTrigger.EventType,
            type: Knock.Management.SourceEventTrigger.TypeValue,
            integrationSourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            integrationSourceKey: String?,
            triggerParameters: Knock.Management.TriggerParameters?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.type = type
            self.integrationSourceId = integrationSourceId
            self.integrationSourceKey = integrationSourceKey
            self.triggerParameters = triggerParameters
        }
    }
}

extension Knock.Management.SourceEventTrigger.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.SourceEventTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.SourceEventTrigger {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case track
    }
}

extension Knock.Management.SourceEventTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourceEvent = "source_event"
    }
}
