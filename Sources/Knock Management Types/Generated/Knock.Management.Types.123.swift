public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRunCounts: Hashable, Sendable, JSON.Coded {
        public var cancelled: Int64
        public var completed: Int64
        public var errored: Int64
        public var exited: Int64
        public var triggered: Int64

        public init(cancelled: Int64, completed: Int64, errored: Int64, exited: Int64, triggered: Int64) {
            self.cancelled = cancelled
            self.completed = completed
            self.errored = errored
            self.exited = exited
            self.triggered = triggered
        }
    }
}
