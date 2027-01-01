public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailLayout: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlLayout: String
        public var key: String
        public var name: String
        public var sha: String
        public var textLayout: String
        public var brandingOverrides: Knock.Management.BrandingOverrides?
        public var environment: String?
        public var footerLinks: [Knock.Management.EmailLayout.FooterLinks]?
        public var isMjml: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlLayout: String,
            key: String,
            name: String,
            sha: String,
            textLayout: String,
            brandingOverrides: Knock.Management.BrandingOverrides? = nil,
            environment: String? = nil,
            footerLinks: [Knock.Management.EmailLayout.FooterLinks]? = nil,
            isMjml: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.htmlLayout = htmlLayout
            self.key = key
            self.name = name
            self.sha = sha
            self.textLayout = textLayout
            self.brandingOverrides = brandingOverrides
            self.environment = environment
            self.footerLinks = footerLinks
            self.isMjml = isMjml
            self.updatedAt = updatedAt
        }
    }
}

extension Knock.Management.EmailLayout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FooterLinks: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var url: String

        public init(text: String, url: String) {
            self.text = text
            self.url = url
        }
    }
}
