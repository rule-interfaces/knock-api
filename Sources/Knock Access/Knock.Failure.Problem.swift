extension Knock.Failure {
    @frozen public struct Problem: Hashable, Sendable {
        public var field: String?
        public var message: String
        public var type: String?

        public init(field: String? = nil, message: String, type: String? = nil) {
            self.field = field
            self.message = message
            self.type = type
        }
    }
}
