public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceCenterSignedUrlResponse: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var url: String

        public init(token: String, url: String) {
            self.token = token
            self.url = url
        }
    }
}
