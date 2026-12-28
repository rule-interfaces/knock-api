public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideActivationUrlPattern: Hashable, Sendable, JSON.Coded {
        public var directive: Knock.Management.GuideActivationUrlPattern.Directive
        public var pathname: String?
        public var search: String?

        public init(directive: Knock.Management.GuideActivationUrlPattern.Directive, pathname: String? = nil, search: String? = nil) {
            self.directive = directive
            self.pathname = pathname
            self.search = search
        }
    }
}

extension Knock.Management.GuideActivationUrlPattern.Directive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Knock.Management.GuideActivationUrlPattern {
    public enum Directive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}
