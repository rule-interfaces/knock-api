public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicAudienceRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Knock.Management.DynamicAudienceRequest.TypeValue
        public var description: String?
        public var segments: [Knock.Management.DynamicAudienceRequest.Segments]?

        public init(name: String, description: String? = nil, segments: [Knock.Management.DynamicAudienceRequest.Segments]? = nil) {
            self.name = name
            self.description = description
            self.segments = segments
            self.type = .dynamic
        }

        private init(name: String, type: Knock.Management.DynamicAudienceRequest.TypeValue, description: String?, segments: [Knock.Management.DynamicAudienceRequest.Segments]?) {
            self.name = name
            self.type = type
            self.description = description
            self.segments = segments
        }
    }
}

extension Knock.Management.DynamicAudienceRequest.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.DynamicAudienceRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var conditions: [Knock.Management.AudienceCondition]

        public init(conditions: [Knock.Management.AudienceCondition]) {
            self.conditions = conditions
        }
    }
}

extension Knock.Management.DynamicAudienceRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamic
    }
}
