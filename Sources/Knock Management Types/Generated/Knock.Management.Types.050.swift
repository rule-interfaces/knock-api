public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guide: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public var sha: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var activationUrlPatterns: [Knock.Management.GuideActivationUrlPattern]?
        public var activationUrlRules: [Knock.Management.GuideActivationUrlRule]?
        public var activeFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var activeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var channelKey: String?
        public var description: String?
        public var guideAudienceConditions: Knock.Management.Guide.GuideAudienceConditions?
        public var scopedPerTenant: Bool?
        public var semver: String?
        public var steps: [Knock.Management.GuideStep]?
        public var tags: [String]?
        public var targetAudienceKey: String?
        public var targetAudienceStrictTenancy: Bool?
        public var targetPropertyConditions: Knock.Management.Guide.TargetPropertyConditions?
        public var type: String?
        public var valid: Bool?

        public init(
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            sha: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            activationUrlPatterns: [Knock.Management.GuideActivationUrlPattern]? = nil,
            activationUrlRules: [Knock.Management.GuideActivationUrlRule]? = nil,
            activeFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            activeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            channelKey: String? = nil,
            description: String? = nil,
            guideAudienceConditions: Knock.Management.Guide.GuideAudienceConditions? = nil,
            scopedPerTenant: Bool? = nil,
            semver: String? = nil,
            steps: [Knock.Management.GuideStep]? = nil,
            tags: [String]? = nil,
            targetAudienceKey: String? = nil,
            targetAudienceStrictTenancy: Bool? = nil,
            targetPropertyConditions: Knock.Management.Guide.TargetPropertyConditions? = nil,
            type: String? = nil,
            valid: Bool? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.sha = sha
            self.updatedAt = updatedAt
            self.activationUrlPatterns = activationUrlPatterns
            self.activationUrlRules = activationUrlRules
            self.activeFrom = activeFrom
            self.activeUntil = activeUntil
            self.channelKey = channelKey
            self.description = description
            self.guideAudienceConditions = guideAudienceConditions
            self.scopedPerTenant = scopedPerTenant
            self.semver = semver
            self.steps = steps
            self.tags = tags
            self.targetAudienceKey = targetAudienceKey
            self.targetAudienceStrictTenancy = targetAudienceStrictTenancy
            self.targetPropertyConditions = targetPropertyConditions
            self.type = type
            self.valid = valid
        }
    }
}

extension Knock.Management.Guide.GuideAudienceConditions {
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

extension Knock.Management.Guide.TargetPropertyConditions {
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

extension Knock.Management.Guide {
    public enum GuideAudienceConditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.Guide {
    public enum TargetPropertyConditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}
