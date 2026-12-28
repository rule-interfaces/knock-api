public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct TranslationCommitResourceMetadata: Hashable, Sendable, JSON.Coded {
        public var localeCode: String
        public var namespace: String?
        public var tenant: String?

        public init(localeCode: String, namespace: String? = nil, tenant: String? = nil) {
            self.localeCode = localeCode
            self.namespace = namespace
            self.tenant = tenant
        }
    }
}
