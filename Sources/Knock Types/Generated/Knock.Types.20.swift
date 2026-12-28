public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushChannelDataTokensOnly: Hashable, Sendable, JSON.Coded {
        public var tokens: [String]

        public init(tokens: [String]) {
            self.tokens = tokens
        }
    }
}
