import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagePushContent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var body: String
        public var title: String
        public var token: String
        public var data: JSON?

        public init(typename: String, body: String, title: String, token: String, data: JSON? = nil) {
            self.typename = typename
            self.body = body
            self.title = title
            self.token = token
            self.data = data
        }
    }
}
