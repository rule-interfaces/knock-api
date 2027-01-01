public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceCenterDomainRequest: Hashable, Sendable, JSON.Coded {
        public var environments: [String]?
        public var type: String?

        public init(environments: [String]? = nil, type: String? = nil) {
            self.environments = environments
            self.type = type
        }
    }
}
