public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourcePreprocessScript: Hashable, Sendable, JSON.Coded {
        public let language: Knock.Management.SourcePreprocessScript.Language
        public var source: String

        public init(source: String) {
            self.source = source
            self.language = .javascript
        }

        private init(language: Knock.Management.SourcePreprocessScript.Language, source: String) {
            self.language = language
            self.source = source
        }
    }
}

extension Knock.Management.SourcePreprocessScript.Language {
    public var description: String { rawValue }
}

extension Knock.Management.SourcePreprocessScript {
    public enum Language: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case javascript
    }
}
