public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailPartialBlock: Hashable, Sendable, JSON.Coded {
        public var attrs: JSON
        public var key: String
        public var name: String
        public let type: Knock.Management.EmailPartialBlock.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var layoutAttrs: Knock.Management.EmailPartialBlock.LayoutAttrs?
        public var version: Int64?

        public init(
            attrs: JSON,
            key: String,
            name: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            layoutAttrs: Knock.Management.EmailPartialBlock.LayoutAttrs? = nil,
            version: Int64? = nil
        ) {
            self.attrs = attrs
            self.key = key
            self.name = name
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.version = version
            self.type = .partial
        }

        private init(
            attrs: JSON,
            key: String,
            name: String,
            type: Knock.Management.EmailPartialBlock.TypeValue,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            layoutAttrs: Knock.Management.EmailPartialBlock.LayoutAttrs?,
            version: Int64?
        ) {
            self.attrs = attrs
            self.key = key
            self.name = name
            self.type = type
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.version = version
        }
    }
}

extension Knock.Management.EmailPartialBlock.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.EmailPartialBlock {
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

extension Knock.Management.EmailPartialBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case partial
    }
}
