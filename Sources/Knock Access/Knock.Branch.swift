public import IETF_RFC_9110

extension Knock {
    @frozen public struct Branch: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Knock.Branch: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Knock.Branch: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Knock.Branch {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Knock-Branch") }
}
