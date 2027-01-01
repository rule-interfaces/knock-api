public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudienceTrigger: Hashable, Sendable, JSON.Coded {
        public let audienceActionType: Knock.Management.AudienceTrigger.AudienceActionType
        public var audienceKey: String
        public let type: Knock.Management.AudienceTrigger.TypeValue

        public init(audienceKey: String) {
            self.audienceKey = audienceKey
            self.audienceActionType = .memberAdded
            self.type = .audience
        }

        private init(audienceActionType: Knock.Management.AudienceTrigger.AudienceActionType, audienceKey: String, type: Knock.Management.AudienceTrigger.TypeValue) {
            self.audienceActionType = audienceActionType
            self.audienceKey = audienceKey
            self.type = type
        }
    }
}

extension Knock.Management.AudienceTrigger.AudienceActionType {
    public var description: String { rawValue }
}

extension Knock.Management.AudienceTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.AudienceTrigger {
    public enum AudienceActionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAdded = "member_added"
    }
}

extension Knock.Management.AudienceTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audience
    }
}
