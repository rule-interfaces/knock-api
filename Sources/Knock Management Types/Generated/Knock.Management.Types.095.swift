public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceProviderResponse: Hashable, Sendable, JSON.Coded {
        public var defaultSettings: Knock.Management.SourceProviderResponse.DefaultSettings
        public var key: String
        public var provider: Knock.Management.SourceProviderResponse.Provider
        public var version: String
        public var defaultActionMappings: [Knock.Management.SourceProviderResponse.DefaultActionMappings]?
        public var examplePayloads: [String: [Knock.Management.SourceProviderResponse.ExamplePayloads]]?
        public var staticFields: JSON?

        public init(
            defaultSettings: Knock.Management.SourceProviderResponse.DefaultSettings,
            key: String,
            provider: Knock.Management.SourceProviderResponse.Provider,
            version: String,
            defaultActionMappings: [Knock.Management.SourceProviderResponse.DefaultActionMappings]? = nil,
            examplePayloads: [String: [Knock.Management.SourceProviderResponse.ExamplePayloads]]? = nil,
            staticFields: JSON? = nil
        ) {
            self.defaultSettings = defaultSettings
            self.key = key
            self.provider = provider
            self.version = version
            self.defaultActionMappings = defaultActionMappings
            self.examplePayloads = examplePayloads
            self.staticFields = staticFields
        }
    }
}

extension Knock.Management.SourceProviderResponse.DefaultActionMappings.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflows_trigger": .workflowsTrigger
            case "users_identify": .usersIdentify
            case "users_delete": .usersDelete
            case "objects_set": .objectsSet
            case "objects_delete": .objectsDelete
            case "objects_subscribe": .objectsSubscribe
            case "objects_unsubscribe": .objectsUnsubscribe
            case "tenants_set": .tenantsSet
            case "tenants_delete": .tenantsDelete
            case "audiences_add_member": .audiencesAddMember
            case "audiences_remove_member": .audiencesRemoveMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflowsTrigger: "workflows_trigger"
        case .usersIdentify: "users_identify"
        case .usersDelete: "users_delete"
        case .objectsSet: "objects_set"
        case .objectsDelete: "objects_delete"
        case .objectsSubscribe: "objects_subscribe"
        case .objectsUnsubscribe: "objects_unsubscribe"
        case .tenantsSet: "tenants_set"
        case .tenantsDelete: "tenants_delete"
        case .audiencesAddMember: "audiences_add_member"
        case .audiencesRemoveMember: "audiences_remove_member"
        case .other(let value): value
        }
    }
}

extension Knock.Management.SourceProviderResponse.DefaultActionMappings {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflowsTrigger
        case usersIdentify
        case usersDelete
        case objectsSet
        case objectsDelete
        case objectsSubscribe
        case objectsUnsubscribe
        case tenantsSet
        case tenantsDelete
        case audiencesAddMember
        case audiencesRemoveMember
        case other(String)
    }
}

extension Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript.Language {
    public var description: String { rawValue }
}

extension Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript {
    public enum Language: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case javascript
    }
}

extension Knock.Management.SourceProviderResponse.DefaultSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreprocessingScript: Hashable, Sendable, JSON.Coded {
        public let language: Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript.Language
        public var source: String

        public init(source: String) {
            self.source = source
            self.language = .javascript
        }

        private init(language: Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript.Language, source: String) {
            self.language = language
            self.source = source
        }
    }
}

extension Knock.Management.SourceProviderResponse.Provider.Branding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var primary: String
        public var secondary: String

        public init(primary: String, secondary: String) {
            self.primary = primary
            self.secondary = secondary
        }
    }
}

extension Knock.Management.SourceProviderResponse.Provider.Branding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WordmarkImages: Hashable, Sendable, JSON.Coded {
        public var dark: String
        public var light: String

        public init(dark: String, light: String) {
            self.dark = dark
            self.light = light
        }
    }
}

extension Knock.Management.SourceProviderResponse.Provider.Categories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Billing": .billing
            case "Infrastructure": .infrastructure
            case "Analytics": .analytics
            case "CRM": .crm
            case "Ecommerce": .ecommerce
            case "Communications": .communications
            case "Identity": .identity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "Billing"
        case .infrastructure: "Infrastructure"
        case .analytics: "Analytics"
        case .crm: "CRM"
        case .ecommerce: "Ecommerce"
        case .communications: "Communications"
        case .identity: "Identity"
        case .other(let value): value
        }
    }
}

extension Knock.Management.SourceProviderResponse.Provider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var iconImage: String
        public var wordmarkImages: Knock.Management.SourceProviderResponse.Provider.Branding.WordmarkImages
        public var colors: Knock.Management.SourceProviderResponse.Provider.Branding.Colors?

        public init(
            iconImage: String,
            wordmarkImages: Knock.Management.SourceProviderResponse.Provider.Branding.WordmarkImages,
            colors: Knock.Management.SourceProviderResponse.Provider.Branding.Colors? = nil
        ) {
            self.iconImage = iconImage
            self.wordmarkImages = wordmarkImages
            self.colors = colors
        }
    }
}

extension Knock.Management.SourceProviderResponse.Provider {
    public enum Categories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case infrastructure
        case analytics
        case crm
        case ecommerce
        case communications
        case identity
        case other(String)
    }
}

extension Knock.Management.SourceProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultActionMappings: Hashable, Sendable, JSON.Coded {
        public var actionParameters: JSON
        public var actionType: Knock.Management.SourceProviderResponse.DefaultActionMappings.ActionType
        public var eventType: String

        public init(actionParameters: JSON, actionType: Knock.Management.SourceProviderResponse.DefaultActionMappings.ActionType, eventType: String) {
            self.actionParameters = actionParameters
            self.actionType = actionType
            self.eventType = eventType
        }
    }
}

extension Knock.Management.SourceProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultSettings: Hashable, Sendable, JSON.Coded {
        public var enforceVerification: Bool
        public var eventTypePath: String
        public var idempotencyKeyPath: String?
        public var preprocessingScript: Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript?
        public var timestampPath: String?

        public init(
            enforceVerification: Bool,
            eventTypePath: String,
            idempotencyKeyPath: String? = nil,
            preprocessingScript: Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript? = nil,
            timestampPath: String? = nil
        ) {
            self.enforceVerification = enforceVerification
            self.eventTypePath = eventTypePath
            self.idempotencyKeyPath = idempotencyKeyPath
            self.preprocessingScript = preprocessingScript
            self.timestampPath = timestampPath
        }
    }
}

extension Knock.Management.SourceProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExamplePayloads: Hashable, Sendable, JSON.Coded {
        public var body: JSON?
        public var headers: JSON?

        public init(body: JSON? = nil, headers: JSON? = nil) {
            self.body = body
            self.headers = headers
        }
    }
}

extension Knock.Management.SourceProviderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var categories: [Knock.Management.SourceProviderResponse.Provider.Categories]
        public var description: String
        public var name: String
        public var webhookDocsUrl: String
        public var branding: Knock.Management.SourceProviderResponse.Provider.Branding?
        public var knockTutorialUrl: String?
        public var webhookConfigDeepLink: String?
        public var websiteUrl: String?

        public init(
            categories: [Knock.Management.SourceProviderResponse.Provider.Categories],
            description: String,
            name: String,
            webhookDocsUrl: String,
            branding: Knock.Management.SourceProviderResponse.Provider.Branding? = nil,
            knockTutorialUrl: String? = nil,
            webhookConfigDeepLink: String? = nil,
            websiteUrl: String? = nil
        ) {
            self.categories = categories
            self.description = description
            self.name = name
            self.webhookDocsUrl = webhookDocsUrl
            self.branding = branding
            self.knockTutorialUrl = knockTutorialUrl
            self.webhookConfigDeepLink = webhookConfigDeepLink
            self.websiteUrl = websiteUrl
        }
    }
}
