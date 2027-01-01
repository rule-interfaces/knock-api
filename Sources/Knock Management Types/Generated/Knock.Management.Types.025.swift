public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environmentSettings: [String: Knock.Management.SourceEnvironmentSettings]
        public var key: String
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customImageUrl: String?
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environmentSettings: [String: Knock.Management.SourceEnvironmentSettings],
            key: String,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customImageUrl: String? = nil,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.environmentSettings = environmentSettings
            self.key = key
            self.name = name
            self.updatedAt = updatedAt
            self.customImageUrl = customImageUrl
            self.description = description
        }
    }
}
