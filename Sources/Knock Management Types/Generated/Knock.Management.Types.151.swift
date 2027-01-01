public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDividerBlock: Hashable, Sendable, JSON.Coded {
        public let type: Knock.Management.EmailDividerBlock.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var layoutAttrs: Knock.Management.EmailDividerBlock.LayoutAttrs?
        public var version: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, layoutAttrs: Knock.Management.EmailDividerBlock.LayoutAttrs? = nil, version: Int64? = nil) {
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.version = version
            self.type = .divider
        }

        private init(type: Knock.Management.EmailDividerBlock.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?, layoutAttrs: Knock.Management.EmailDividerBlock.LayoutAttrs?, version: Int64?) {
            self.type = type
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.version = version
        }
    }
}

extension Knock.Management.EmailDividerBlock.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.EmailDividerBlock {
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

extension Knock.Management.EmailDividerBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case divider
    }
}
