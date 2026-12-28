import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageSmsContent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var body: String
        public var to: String

        public init(typename: String, body: String, to: String) {
            self.typename = typename
            self.body = body
            self.to = to
        }
    }
}
