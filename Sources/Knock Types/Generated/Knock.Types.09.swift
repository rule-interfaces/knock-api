public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceSetCommercialSubscribedSetting: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Condition]

        public init(conditions: [Knock.Condition]) {
            self.conditions = conditions
        }
    }
}
