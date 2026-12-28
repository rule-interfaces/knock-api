public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingOverrides: Hashable, Sendable, JSON.Coded {
        public var darkIconUrl: String?
        public var darkLogoUrl: String?
        public var darkPrimaryColor: String?
        public var darkPrimaryColorContrast: String?
        public var iconUrl: String?
        public var logoUrl: String?
        public var primaryColor: String?
        public var primaryColorContrast: String?
        public var primaryTextColor: String?
        public var secondaryTextColor: String?

        public init(
            darkIconUrl: String? = nil,
            darkLogoUrl: String? = nil,
            darkPrimaryColor: String? = nil,
            darkPrimaryColorContrast: String? = nil,
            iconUrl: String? = nil,
            logoUrl: String? = nil,
            primaryColor: String? = nil,
            primaryColorContrast: String? = nil,
            primaryTextColor: String? = nil,
            secondaryTextColor: String? = nil
        ) {
            self.darkIconUrl = darkIconUrl
            self.darkLogoUrl = darkLogoUrl
            self.darkPrimaryColor = darkPrimaryColor
            self.darkPrimaryColorContrast = darkPrimaryColorContrast
            self.iconUrl = iconUrl
            self.logoUrl = logoUrl
            self.primaryColor = primaryColor
            self.primaryColorContrast = primaryColorContrast
            self.primaryTextColor = primaryTextColor
            self.secondaryTextColor = secondaryTextColor
        }
    }
}
