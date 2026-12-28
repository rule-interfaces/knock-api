public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticAudienceRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Knock.Management.StaticAudienceRequest.TypeValue
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
            self.type = .`static`
        }

        private init(name: String, type: Knock.Management.StaticAudienceRequest.TypeValue, description: String?) {
            self.name = name
            self.type = type
            self.description = description
        }
    }
}

extension Knock.Management.StaticAudienceRequest.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.StaticAudienceRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
