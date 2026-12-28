public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let eventType: Knock.Management.GoalCompletedEvent.EventType

        public init() {
            self.eventType = .goalCompleted
        }

        private init(eventType: Knock.Management.GoalCompletedEvent.EventType) {
            self.eventType = eventType
        }
    }
}

extension Knock.Management.GoalCompletedEvent.EventType {
    public var description: String { rawValue }
}

extension Knock.Management.GoalCompletedEvent {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalCompleted = "goal_completed"
    }
}
