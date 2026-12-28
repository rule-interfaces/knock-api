public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowWaitForEventAudienceEvent: Hashable, Sendable, JSON.Coded {
        public var audienceKey: String
        public var eventKey: Knock.Management.WorkflowWaitForEventAudienceEvent.EventKey
        public let eventType: Knock.Management.WorkflowWaitForEventAudienceEvent.EventType

        public init(audienceKey: String, eventKey: Knock.Management.WorkflowWaitForEventAudienceEvent.EventKey) {
            self.audienceKey = audienceKey
            self.eventKey = eventKey
            self.eventType = .audience
        }

        private init(audienceKey: String, eventKey: Knock.Management.WorkflowWaitForEventAudienceEvent.EventKey, eventType: Knock.Management.WorkflowWaitForEventAudienceEvent.EventType) {
            self.audienceKey = audienceKey
            self.eventKey = eventKey
            self.eventType = eventType
        }
    }
}

extension Knock.Management.WorkflowWaitForEventAudienceEvent.EventKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enter": .enter
            case "exit": .exit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enter: "enter"
        case .exit: "exit"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowWaitForEventAudienceEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowWaitForEventAudienceEvent {
    public enum EventKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enter
        case exit
        case other(String)
    }
}

extension Knock.Management.WorkflowWaitForEventAudienceEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audience
    }
}
