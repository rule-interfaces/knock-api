public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tenant: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var id: String
        public var name: String?
        public var settings: Knock.Tenant.Settings?
        @Rest
        public var additional: [String: JSON]

        public init(typename: String, id: String, name: String? = nil, settings: Knock.Tenant.Settings? = nil, additional: [String: JSON] = [:]) {
            self.typename = typename
            self.id = id
            self.name = name
            self.settings = settings
            self.additional = additional
        }
    }
}

extension Knock.Tenant.Settings.PreferenceSet {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["id"]) { return .preferenceSet(try Knock.PreferenceSet.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSet(let value): try Knock.PreferenceSet.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Tenant.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var darkIconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var darkLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var darkPrimaryColor: String?
        public var darkPrimaryColorContrast: String?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var primaryColor: String?
        public var primaryColorContrast: String?

        public init(
            darkIconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            darkLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            darkPrimaryColor: String? = nil,
            darkPrimaryColorContrast: String? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            primaryColor: String? = nil,
            primaryColorContrast: String? = nil
        ) {
            self.darkIconUrl = darkIconUrl
            self.darkLogoUrl = darkLogoUrl
            self.darkPrimaryColor = darkPrimaryColor
            self.darkPrimaryColorContrast = darkPrimaryColorContrast
            self.iconUrl = iconUrl
            self.logoUrl = logoUrl
            self.primaryColor = primaryColor
            self.primaryColorContrast = primaryColorContrast
        }
    }
}

extension Knock.Tenant.Settings {
    public enum PreferenceSet: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSet(Knock.PreferenceSet)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Tenant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var branding: Knock.Tenant.Settings.Branding?
        public var preferenceSet: Knock.Tenant.Settings.PreferenceSet?

        public init(branding: Knock.Tenant.Settings.Branding? = nil, preferenceSet: Knock.Tenant.Settings.PreferenceSet? = nil) {
            self.branding = branding
            self.preferenceSet = preferenceSet
        }
    }
}
