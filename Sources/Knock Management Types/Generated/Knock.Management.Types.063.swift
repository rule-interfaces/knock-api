public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translation: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var format: Knock.Management.Translation.Format
        public var localeCode: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String?
        public var namespace: String?
        public var sha: String?
        public var tenant: String?

        public init(
            content: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            format: Knock.Management.Translation.Format,
            localeCode: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String? = nil,
            namespace: String? = nil,
            sha: String? = nil,
            tenant: String? = nil
        ) {
            self.content = content
            self.createdAt = createdAt
            self.format = format
            self.localeCode = localeCode
            self.updatedAt = updatedAt
            self.environment = environment
            self.namespace = namespace
            self.sha = sha
            self.tenant = tenant
        }
    }
}

extension Knock.Management.Translation.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "po": .po
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .po: "po"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Translation {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case po
        case other(String)
    }
}
