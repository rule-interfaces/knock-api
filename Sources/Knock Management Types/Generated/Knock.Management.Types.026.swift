public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhoamiResponse: Hashable, Sendable, JSON.Coded {
        public var accountFeatures: Knock.Management.WhoamiResponse.AccountFeatures
        public var accountName: String
        public var accountSlug: String
        public var type: Knock.Management.WhoamiResponse.TypeValue
        public var serviceTokenName: String?
        public var userEmail: String?
        public var userId: String?
        public var userName: String?

        public init(
            accountFeatures: Knock.Management.WhoamiResponse.AccountFeatures,
            accountName: String,
            accountSlug: String,
            type: Knock.Management.WhoamiResponse.TypeValue,
            serviceTokenName: String? = nil,
            userEmail: String? = nil,
            userId: String? = nil,
            userName: String? = nil
        ) {
            self.accountFeatures = accountFeatures
            self.accountName = accountName
            self.accountSlug = accountSlug
            self.type = type
            self.serviceTokenName = serviceTokenName
            self.userEmail = userEmail
            self.userId = userId
            self.userName = userName
        }
    }
}

extension Knock.Management.WhoamiResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "service_token": .serviceToken
            case "oauth_context": .oauthContext
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceToken: "service_token"
        case .oauthContext: "oauth_context"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WhoamiResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFeatures: Hashable, Sendable, JSON.Coded {
        public var batchItemsRenderLimitAllowed: Bool?
        public var customBrandingAllowed: Bool?
        public var dataRetentionDays: Int64?
        public var dataWarehouseExtensionAllowed: Bool?
        public var datadogExtensionAllowed: Bool?
        public var dsyncAllowed: Bool?
        public var guidesMonthlyNotifiedRecipientsLimit: Int64?
        public var guidesPerTenantScopeAllowed: Bool?
        public var heapExtensionAllowed: Bool?
        public var knockBrandingRequired: Bool?
        public var litmusEmailPreviewAllowed: Bool?
        public var messageSentLimit: Int64?
        public var newRelicExtensionAllowed: Bool?
        public var permissionGroupsAllowed: Bool?
        public var segmentExtensionAllowed: Bool?
        public var selfServeAllowed: Bool?
        public var ssoAllowed: Bool?
        public var tenantPreferencesAllowed: Bool?
        public var translationIntegrationsAllowed: Bool?
        public var translationsAllowed: Bool?

        public init(
            batchItemsRenderLimitAllowed: Bool? = nil,
            customBrandingAllowed: Bool? = nil,
            dataRetentionDays: Int64? = nil,
            dataWarehouseExtensionAllowed: Bool? = nil,
            datadogExtensionAllowed: Bool? = nil,
            dsyncAllowed: Bool? = nil,
            guidesMonthlyNotifiedRecipientsLimit: Int64? = nil,
            guidesPerTenantScopeAllowed: Bool? = nil,
            heapExtensionAllowed: Bool? = nil,
            knockBrandingRequired: Bool? = nil,
            litmusEmailPreviewAllowed: Bool? = nil,
            messageSentLimit: Int64? = nil,
            newRelicExtensionAllowed: Bool? = nil,
            permissionGroupsAllowed: Bool? = nil,
            segmentExtensionAllowed: Bool? = nil,
            selfServeAllowed: Bool? = nil,
            ssoAllowed: Bool? = nil,
            tenantPreferencesAllowed: Bool? = nil,
            translationIntegrationsAllowed: Bool? = nil,
            translationsAllowed: Bool? = nil
        ) {
            self.batchItemsRenderLimitAllowed = batchItemsRenderLimitAllowed
            self.customBrandingAllowed = customBrandingAllowed
            self.dataRetentionDays = dataRetentionDays
            self.dataWarehouseExtensionAllowed = dataWarehouseExtensionAllowed
            self.datadogExtensionAllowed = datadogExtensionAllowed
            self.dsyncAllowed = dsyncAllowed
            self.guidesMonthlyNotifiedRecipientsLimit = guidesMonthlyNotifiedRecipientsLimit
            self.guidesPerTenantScopeAllowed = guidesPerTenantScopeAllowed
            self.heapExtensionAllowed = heapExtensionAllowed
            self.knockBrandingRequired = knockBrandingRequired
            self.litmusEmailPreviewAllowed = litmusEmailPreviewAllowed
            self.messageSentLimit = messageSentLimit
            self.newRelicExtensionAllowed = newRelicExtensionAllowed
            self.permissionGroupsAllowed = permissionGroupsAllowed
            self.segmentExtensionAllowed = segmentExtensionAllowed
            self.selfServeAllowed = selfServeAllowed
            self.ssoAllowed = ssoAllowed
            self.tenantPreferencesAllowed = tenantPreferencesAllowed
            self.translationIntegrationsAllowed = translationIntegrationsAllowed
            self.translationsAllowed = translationsAllowed
        }
    }
}

extension Knock.Management.WhoamiResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceToken
        case oauthContext
        case other(String)
    }
}
