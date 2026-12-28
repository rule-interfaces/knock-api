public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailButtonSetBlockButton: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var label: String
        public var variant: Knock.Management.EmailButtonSetBlockButton.Variant
        public var sizeAttrs: Knock.Management.EmailButtonSetBlockButton.SizeAttrs?
        public var styleAttrs: Knock.Management.EmailButtonSetBlockButton.StyleAttrs?

        public init(
            action: String,
            label: String,
            variant: Knock.Management.EmailButtonSetBlockButton.Variant,
            sizeAttrs: Knock.Management.EmailButtonSetBlockButton.SizeAttrs? = nil,
            styleAttrs: Knock.Management.EmailButtonSetBlockButton.StyleAttrs? = nil
        ) {
            self.action = action
            self.label = label
            self.variant = variant
            self.sizeAttrs = sizeAttrs
            self.styleAttrs = styleAttrs
        }
    }
}

extension Knock.Management.EmailButtonSetBlockButton.SizeAttrs.Size {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sm": .sm
            case "md": .md
            case "lg": .lg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sm: "sm"
        case .md: "md"
        case .lg: "lg"
        case .other(let value): value
        }
    }
}

extension Knock.Management.EmailButtonSetBlockButton.SizeAttrs {
    public enum Size: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sm
        case md
        case lg
        case other(String)
    }
}

extension Knock.Management.EmailButtonSetBlockButton.Variant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "solid": .solid
            case "outline": .outline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .solid: "solid"
        case .outline: "outline"
        case .other(let value): value
        }
    }
}

extension Knock.Management.EmailButtonSetBlockButton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SizeAttrs: Hashable, Sendable, JSON.Coded {
        public var isFullwidth: Bool?
        public var size: Knock.Management.EmailButtonSetBlockButton.SizeAttrs.Size?

        public init(isFullwidth: Bool? = nil, size: Knock.Management.EmailButtonSetBlockButton.SizeAttrs.Size? = nil) {
            self.isFullwidth = isFullwidth
            self.size = size
        }
    }
}

extension Knock.Management.EmailButtonSetBlockButton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StyleAttrs: Hashable, Sendable, JSON.Coded {
        public var backgroundColor: String?
        public var borderColor: String?
        public var borderRadius: Int64?
        public var borderWidth: Int64?
        public var textColor: String?

        public init(backgroundColor: String? = nil, borderColor: String? = nil, borderRadius: Int64? = nil, borderWidth: Int64? = nil, textColor: String? = nil) {
            self.backgroundColor = backgroundColor
            self.borderColor = borderColor
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.textColor = textColor
        }
    }
}

extension Knock.Management.EmailButtonSetBlockButton {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solid
        case outline
        case other(String)
    }
}
