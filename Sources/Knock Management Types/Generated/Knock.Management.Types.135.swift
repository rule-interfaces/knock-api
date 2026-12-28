public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailImageBlock: Hashable, Sendable, JSON.Coded {
        public let type: Knock.Management.EmailImageBlock.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var action: String?
        public var alt: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var layoutAttrs: Knock.Management.EmailImageBlock.LayoutAttrs?
        public var styleAttrs: Knock.Management.EmailImageBlock.StyleAttrs?
        public var version: Int64?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            action: String? = nil,
            alt: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            layoutAttrs: Knock.Management.EmailImageBlock.LayoutAttrs? = nil,
            styleAttrs: Knock.Management.EmailImageBlock.StyleAttrs? = nil,
            version: Int64? = nil
        ) {
            self.url = url
            self.action = action
            self.alt = alt
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.styleAttrs = styleAttrs
            self.version = version
            self.type = .image
        }

        private init(
            type: Knock.Management.EmailImageBlock.TypeValue,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            action: String?,
            alt: String?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            layoutAttrs: Knock.Management.EmailImageBlock.LayoutAttrs?,
            styleAttrs: Knock.Management.EmailImageBlock.StyleAttrs?,
            version: Int64?
        ) {
            self.type = type
            self.url = url
            self.action = action
            self.alt = alt
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.styleAttrs = styleAttrs
            self.version = version
        }
    }
}

extension Knock.Management.EmailImageBlock.LayoutAttrs.HorizontalAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "left": .left
            case "center": .center
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "left"
        case .center: "center"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Knock.Management.EmailImageBlock.LayoutAttrs {
    public enum HorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case center
        case right
        case other(String)
    }
}

extension Knock.Management.EmailImageBlock.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.EmailImageBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayoutAttrs: Hashable, Sendable, JSON.Coded {
        public var horizontalAlign: Knock.Management.EmailImageBlock.LayoutAttrs.HorizontalAlign
        public var paddingBottom: Int64
        public var paddingLeft: Int64
        public var paddingRight: Int64
        public var paddingTop: Int64

        public init(horizontalAlign: Knock.Management.EmailImageBlock.LayoutAttrs.HorizontalAlign, paddingBottom: Int64, paddingLeft: Int64, paddingRight: Int64, paddingTop: Int64) {
            self.horizontalAlign = horizontalAlign
            self.paddingBottom = paddingBottom
            self.paddingLeft = paddingLeft
            self.paddingRight = paddingRight
            self.paddingTop = paddingTop
        }
    }
}

extension Knock.Management.EmailImageBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StyleAttrs: Hashable, Sendable, JSON.Coded {
        public var width: String?

        public init(width: String? = nil) {
            self.width = width
        }
    }
}

extension Knock.Management.EmailImageBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
