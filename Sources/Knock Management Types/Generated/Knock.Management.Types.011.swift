public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloneGoalRequest: Hashable, Sendable, JSON.Coded {
        public var environment: String
        public var key: String
        public var name: String

        public init(environment: String, key: String, name: String) {
            self.environment = environment
            self.key = key
            self.name = name
        }
    }
}
