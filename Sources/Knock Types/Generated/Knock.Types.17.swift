public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceCenterConfigWithMetadata: Hashable, Sendable, JSON.Coded {
        public var branding: Knock.PreferenceCenterConfigWithMetadata.Branding
        public var config: Knock.PreferenceCenterConfigData
        public var enabled: Bool
        public var accountName: String?
        public var knockBrandingRequired: Bool?
        public var userEmail: String?

        public init(
            branding: Knock.PreferenceCenterConfigWithMetadata.Branding,
            config: Knock.PreferenceCenterConfigData,
            enabled: Bool,
            accountName: String? = nil,
            knockBrandingRequired: Bool? = nil,
            userEmail: String? = nil
        ) {
            self.branding = branding
            self.config = config
            self.enabled = enabled
            self.accountName = accountName
            self.knockBrandingRequired = knockBrandingRequired
            self.userEmail = userEmail
        }
    }
}

extension Knock.PreferenceCenterConfigWithMetadata.Branding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dark: Hashable, Sendable, JSON.Coded {
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var primaryColor: String?
        public var primaryColorContrast: String?

        public init(iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, primaryColor: String? = nil, primaryColorContrast: String? = nil) {
            self.iconUrl = iconUrl
            self.logoUrl = logoUrl
            self.primaryColor = primaryColor
            self.primaryColorContrast = primaryColorContrast
        }
    }
}

extension Knock.PreferenceCenterConfigWithMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var primaryColor: String?
        public var primaryColorContrast: String?
        public var dark: Knock.PreferenceCenterConfigWithMetadata.Branding.Dark?

        public init(
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            primaryColor: String? = nil,
            primaryColorContrast: String? = nil,
            dark: Knock.PreferenceCenterConfigWithMetadata.Branding.Dark? = nil
        ) {
            self.iconUrl = iconUrl
            self.logoUrl = logoUrl
            self.primaryColor = primaryColor
            self.primaryColorContrast = primaryColorContrast
            self.dark = dark
        }
    }
}
