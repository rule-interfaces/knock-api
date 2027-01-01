public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStepRunCounts: Hashable, Sendable, JSON.Coded {
        public var errored: Int64
        public var halted: Int64
        public var reached: Int64
        public var skipped: Int64

        public init(errored: Int64, halted: Int64, reached: Int64, skipped: Int64) {
            self.errored = errored
            self.halted = halted
            self.reached = reached
            self.skipped = skipped
        }
    }
}
