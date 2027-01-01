public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromoteGroup: Hashable, Sendable, JSON.Coded {
        public var commitCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var source: String
        public var sourceType: Knock.Management.PromoteGroup.SourceType
        public var toEnvironment: String
        public var actor: Knock.Management.PromoteGroup.Actor?

        public init(
            commitCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            sourceType: Knock.Management.PromoteGroup.SourceType,
            toEnvironment: String,
            actor: Knock.Management.PromoteGroup.Actor? = nil
        ) {
            self.commitCount = commitCount
            self.createdAt = createdAt
            self.id = id
            self.source = source
            self.sourceType = sourceType
            self.toEnvironment = toEnvironment
            self.actor = actor
        }
    }
}

extension Knock.Management.PromoteGroup.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "environment": .environment
            case "branch": .branch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environment: "environment"
        case .branch: "branch"
        case .other(let value): value
        }
    }
}

extension Knock.Management.PromoteGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?

        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension Knock.Management.PromoteGroup {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environment
        case branch
        case other(String)
    }
}
