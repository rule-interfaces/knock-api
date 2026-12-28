public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailButtonSetBlock: Hashable, Sendable, JSON.Coded {
        public var buttons: [Knock.Management.EmailButtonSetBlockButton]
        public let type: Knock.Management.EmailButtonSetBlock.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var layoutAttrs: Knock.Management.EmailButtonSetBlock.LayoutAttrs?
        public var version: Int64?

        public init(
            buttons: [Knock.Management.EmailButtonSetBlockButton],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            layoutAttrs: Knock.Management.EmailButtonSetBlock.LayoutAttrs? = nil,
            version: Int64? = nil
        ) {
            self.buttons = buttons
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.version = version
            self.type = .buttonSet
        }

        private init(
            buttons: [Knock.Management.EmailButtonSetBlockButton],
            type: Knock.Management.EmailButtonSetBlock.TypeValue,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            layoutAttrs: Knock.Management.EmailButtonSetBlock.LayoutAttrs?,
            version: Int64?
        ) {
            self.buttons = buttons
            self.type = type
            self.id = id
            self.layoutAttrs = layoutAttrs
            self.version = version
        }
    }
}

extension Knock.Management.EmailButtonSetBlock.LayoutAttrs.HorizontalAlign {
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

extension Knock.Management.EmailButtonSetBlock.LayoutAttrs {
    public enum HorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case center
        case right
        case other(String)
    }
}

extension Knock.Management.EmailButtonSetBlock.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.EmailButtonSetBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayoutAttrs: Hashable, Sendable, JSON.Coded {
        public var columnGap: Int64
        public var horizontalAlign: Knock.Management.EmailButtonSetBlock.LayoutAttrs.HorizontalAlign
        public var paddingBottom: Int64
        public var paddingLeft: Int64
        public var paddingRight: Int64
        public var paddingTop: Int64

        public init(
            columnGap: Int64,
            horizontalAlign: Knock.Management.EmailButtonSetBlock.LayoutAttrs.HorizontalAlign,
            paddingBottom: Int64,
            paddingLeft: Int64,
            paddingRight: Int64,
            paddingTop: Int64
        ) {
            self.columnGap = columnGap
            self.horizontalAlign = horizontalAlign
            self.paddingBottom = paddingBottom
            self.paddingLeft = paddingLeft
            self.paddingRight = paddingRight
            self.paddingTop = paddingTop
        }
    }
}

extension Knock.Management.EmailButtonSetBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case buttonSet = "button_set"
    }
}
