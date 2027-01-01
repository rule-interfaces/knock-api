public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticAudience: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public let type: Knock.Management.StaticAudience.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var sha: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            sha: String? = nil
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
            self.sha = sha
            self.type = .`static`
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            type: Knock.Management.StaticAudience.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            sha: String?
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.type = type
            self.updatedAt = updatedAt
            self.description = description
            self.sha = sha
        }
    }
}

extension Knock.Management.StaticAudience.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.StaticAudience {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
