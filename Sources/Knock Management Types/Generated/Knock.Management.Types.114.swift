public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideGroupDisplaySequence: Hashable, Sendable, JSON.Coded {
        public var throttled: [String]
        public var unthrottled: [String]

        public init(throttled: [String], unthrottled: [String]) {
            self.throttled = throttled
            self.unthrottled = unthrottled
        }
    }
}
