public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicAudience: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public let type: Knock.Management.DynamicAudience.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var segments: [Knock.Management.DynamicAudience.Segments]?
        public var sha: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            segments: [Knock.Management.DynamicAudience.Segments]? = nil,
            sha: String? = nil
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
            self.segments = segments
            self.sha = sha
            self.type = .dynamic
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            type: Knock.Management.DynamicAudience.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            segments: [Knock.Management.DynamicAudience.Segments]?,
            sha: String?
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.type = type
            self.updatedAt = updatedAt
            self.description = description
            self.segments = segments
            self.sha = sha
        }
    }
}

extension Knock.Management.DynamicAudience.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.DynamicAudience {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.AudienceCondition]

        public init(conditions: [Knock.Management.AudienceCondition]) {
            self.conditions = conditions
        }
    }
}

extension Knock.Management.DynamicAudience {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamic
    }
}
