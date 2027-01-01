public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var author: Knock.Management.Commit.Author
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resource: Knock.Management.Commit.Resource
        public var commitMessage: String?
        public var promoteGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var promotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var promotedFromCommitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            author: Knock.Management.Commit.Author,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resource: Knock.Management.Commit.Resource,
            commitMessage: String? = nil,
            promoteGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            promotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            promotedFromCommitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.author = author
            self.createdAt = createdAt
            self.environment = environment
            self.id = id
            self.resource = resource
            self.commitMessage = commitMessage
            self.promoteGroupId = promoteGroupId
            self.promotedAt = promotedAt
            self.promotedFromCommitId = promotedFromCommitId
        }
    }
}

extension Knock.Management.Commit.Resource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audience": .audience
            case "email_layout": .emailLayout
            case "guide": .guide
            case "message_type": .messageType
            case "partial": .partial
            case "reusable_request": .reusableRequest
            case "translation": .translation
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audience: "audience"
        case .emailLayout: "email_layout"
        case .guide: "guide"
        case .messageType: "message_type"
        case .partial: "partial"
        case .reusableRequest: "reusable_request"
        case .translation: "translation"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Commit.Resource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audience
        case emailLayout
        case guide
        case messageType
        case partial
        case reusableRequest
        case translation
        case workflow
        case other(String)
    }
}

extension Knock.Management.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String?

        public init(email: String, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension Knock.Management.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var type: Knock.Management.Commit.Resource.TypeValue
        public var metadata: Knock.Management.TranslationCommitResourceMetadata?

        public init(identifier: String, type: Knock.Management.Commit.Resource.TypeValue, metadata: Knock.Management.TranslationCommitResourceMetadata? = nil) {
            self.identifier = identifier
            self.type = type
            self.metadata = metadata
        }
    }
}
