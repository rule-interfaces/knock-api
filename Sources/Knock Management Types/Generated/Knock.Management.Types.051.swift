public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideRequest: Hashable, Sendable, JSON.Coded {
        public var channelKey: String
        public var name: String
        public var steps: [Knock.Management.GuideStep]
        public var activationUrlPatterns: [Knock.Management.GuideActivationUrlPattern]?
        public var activationUrlRules: [Knock.Management.GuideActivationUrlRule]?
        public var description: String?
        public var guideAudienceConditions: Knock.Management.GuideRequest.GuideAudienceConditions?
        public var scopedPerTenant: Bool?
        public var tags: [String]?
        public var targetAudienceKey: String?
        public var targetAudienceStrictTenancy: Bool?
        public var targetPropertyConditions: Knock.Management.GuideRequest.TargetPropertyConditions?

        public init(
            channelKey: String,
            name: String,
            steps: [Knock.Management.GuideStep],
            activationUrlPatterns: [Knock.Management.GuideActivationUrlPattern]? = nil,
            activationUrlRules: [Knock.Management.GuideActivationUrlRule]? = nil,
            description: String? = nil,
            guideAudienceConditions: Knock.Management.GuideRequest.GuideAudienceConditions? = nil,
            scopedPerTenant: Bool? = nil,
            tags: [String]? = nil,
            targetAudienceKey: String? = nil,
            targetAudienceStrictTenancy: Bool? = nil,
            targetPropertyConditions: Knock.Management.GuideRequest.TargetPropertyConditions? = nil
        ) {
            self.channelKey = channelKey
            self.name = name
            self.steps = steps
            self.activationUrlPatterns = activationUrlPatterns
            self.activationUrlRules = activationUrlRules
            self.description = description
            self.guideAudienceConditions = guideAudienceConditions
            self.scopedPerTenant = scopedPerTenant
            self.tags = tags
            self.targetAudienceKey = targetAudienceKey
            self.targetAudienceStrictTenancy = targetAudienceStrictTenancy
            self.targetPropertyConditions = targetPropertyConditions
        }
    }
}

extension Knock.Management.GuideRequest.GuideAudienceConditions {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .conditionGroup(try Knock.Management.ConditionGroup.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conditionGroup(let value): try Knock.Management.ConditionGroup.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.GuideRequest.TargetPropertyConditions {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .conditionGroup(try Knock.Management.ConditionGroup.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conditionGroup(let value): try Knock.Management.ConditionGroup.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.GuideRequest {
    public enum GuideAudienceConditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.GuideRequest {
    public enum TargetPropertyConditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}
