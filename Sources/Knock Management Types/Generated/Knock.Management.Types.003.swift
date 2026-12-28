public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Goal: Hashable, Sendable, JSON.Coded {
        public var condition: Knock.Management.GoalCondition
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public var sha: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            condition: Knock.Management.GoalCondition,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            sha: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.condition = condition
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.sha = sha
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
