public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSSNSPushChannelDataTargetARNsOnly: Hashable, Sendable, JSON.Coded {
        public var targetArns: [String]

        public init(targetArns: [String]) {
            self.targetArns = targetArns
        }
    }
}
