public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environment: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var order: Int64
        public var owner: Knock.Management.Environment.Owner
        public var slug: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var visibility: Knock.Management.Environment.Visibility
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hidePiiData: Bool?
        public var labelColor: String?
        public var lastCommitAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            order: Int64,
            owner: Knock.Management.Environment.Owner,
            slug: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            visibility: Knock.Management.Environment.Visibility,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hidePiiData: Bool? = nil,
            labelColor: String? = nil,
            lastCommitAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.name = name
            self.order = order
            self.owner = owner
            self.slug = slug
            self.updatedAt = updatedAt
            self.visibility = visibility
            self.deletedAt = deletedAt
            self.hidePiiData = hidePiiData
            self.labelColor = labelColor
            self.lastCommitAt = lastCommitAt
        }
    }
}

extension Knock.Management.Environment.Owner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Environment.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "visible": .visible
            case "hidden": .hidden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visible: "visible"
        case .hidden: "hidden"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Environment {
    public enum Owner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension Knock.Management.Environment {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visible
        case hidden
        case other(String)
    }
}
