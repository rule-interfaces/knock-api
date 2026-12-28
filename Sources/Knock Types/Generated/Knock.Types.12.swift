public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInAppFeedSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var features: Knock.UserInAppFeedSettingsResponse.Features

        public init(features: Knock.UserInAppFeedSettingsResponse.Features) {
            self.features = features
        }
    }
}

extension Knock.UserInAppFeedSettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        public var brandingRequired: Bool

        public init(brandingRequired: Bool) {
            self.brandingRequired = brandingRequired
        }
    }
}
