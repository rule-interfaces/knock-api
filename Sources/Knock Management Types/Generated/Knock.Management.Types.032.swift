public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTypeRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preview: String
        public var description: String?
        public var iconName: String?
        public var semver: String?
        public var variants: [Knock.Management.MessageTypeVariant]?

        public init(name: String, preview: String, description: String? = nil, iconName: String? = nil, semver: String? = nil, variants: [Knock.Management.MessageTypeVariant]? = nil) {
            self.name = name
            self.preview = preview
            self.description = description
            self.iconName = iconName
            self.semver = semver
            self.variants = variants
        }
    }
}
