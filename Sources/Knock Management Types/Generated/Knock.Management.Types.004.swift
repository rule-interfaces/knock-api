public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalAttachmentRequest: Hashable, Sendable, JSON.Coded {
        public var attributionWindowDays: Int64?

        public init(attributionWindowDays: Int64? = nil) {
            self.attributionWindowDays = attributionWindowDays
        }
    }
}
