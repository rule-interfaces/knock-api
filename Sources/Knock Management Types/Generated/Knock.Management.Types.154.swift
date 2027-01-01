public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailMarkdownBlock: Hashable, Sendable, JSON.Coded {
        public var content: String
        public let type: Knock.Management.EmailMarkdownBlock.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var layoutAttrs: Knock.Management.EmailMarkdownBlock.LayoutAttrs?
        public var variant: String?
        public var version: Int64?

        public init(
            content: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            layoutAttrs: Knock.Management.EmailMarkdownBlock.LayoutAttrs? = nil,
            variant: String? = nil,
            version: Int64? = nil
        ) {
            self.content = content
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.variant = variant
            self.version = version
            self.type = .markdown
        }

        private init(
            content: String,
            type: Knock.Management.EmailMarkdownBlock.TypeValue,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            layoutAttrs: Knock.Management.EmailMarkdownBlock.LayoutAttrs?,
            variant: String?,
            version: Int64?
        ) {
            self.content = content
            self.type = type
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.variant = variant
            self.version = version
        }
    }
}

extension Knock.Management.EmailMarkdownBlock.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.EmailMarkdownBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayoutAttrs: Hashable, Sendable, JSON.Coded {
        public var paddingBottom: Int64
        public var paddingLeft: Int64
        public var paddingRight: Int64
        public var paddingTop: Int64

        public init(paddingBottom: Int64, paddingLeft: Int64, paddingRight: Int64, paddingTop: Int64) {
            self.paddingBottom = paddingBottom
            self.paddingLeft = paddingLeft
            self.paddingRight = paddingRight
            self.paddingTop = paddingTop
        }
    }
}

extension Knock.Management.EmailMarkdownBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}
