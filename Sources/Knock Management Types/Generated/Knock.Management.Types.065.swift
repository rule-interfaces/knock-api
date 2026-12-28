public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRequest: Hashable, Sendable, JSON.Coded {
        public var color: String?
        public var description: String?

        public init(color: String? = nil, description: String? = nil) {
            self.color = color
            self.description = description
        }
    }
}
