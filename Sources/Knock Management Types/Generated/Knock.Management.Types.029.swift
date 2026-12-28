public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailLayoutRequest: Hashable, Sendable, JSON.Coded {
        public var htmlLayout: String
        public var name: String
        public var textLayout: String
        public var brandingOverrides: Knock.Management.BrandingOverrides?
        public var footerLinks: [Knock.Management.EmailLayoutRequest.FooterLinks]?
        public var isMjml: Bool?

        public init(
            htmlLayout: String,
            name: String,
            textLayout: String,
            brandingOverrides: Knock.Management.BrandingOverrides? = nil,
            footerLinks: [Knock.Management.EmailLayoutRequest.FooterLinks]? = nil,
            isMjml: Bool? = nil
        ) {
            self.htmlLayout = htmlLayout
            self.name = name
            self.textLayout = textLayout
            self.brandingOverrides = brandingOverrides
            self.footerLinks = footerLinks
            self.isMjml = isMjml
        }
    }
}

extension Knock.Management.EmailLayoutRequest {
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
