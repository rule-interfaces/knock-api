public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranslationRequest: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var format: Knock.Management.TranslationRequest.Format

        public init(content: String, format: Knock.Management.TranslationRequest.Format) {
            self.content = content
            self.format = format
        }
    }
}

extension Knock.Management.TranslationRequest.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "po": .po
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .po: "po"
        case .other(let value): value
        }
    }
}

extension Knock.Management.TranslationRequest {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case po
        case other(String)
    }
}
