public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyResponse: Hashable, Sendable, JSON.Coded {
        public var resultId: String

        public init(resultId: String) {
            self.resultId = resultId
        }
    }
}
