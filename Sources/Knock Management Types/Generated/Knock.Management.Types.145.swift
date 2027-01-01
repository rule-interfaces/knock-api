public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct ChannelProviderSetting: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var required: Bool
        public var secret: Bool
        public var type: Knock.Management.ChannelProviderSetting.TypeValue
        public var `default`: JSON?
        public var `enum`: [String]?

        public init(name: String, required: Bool, secret: Bool, type: Knock.Management.ChannelProviderSetting.TypeValue, default: JSON? = nil, enum: [String]? = nil) {
            self.name = name
            self.required = required
            self.secret = secret
            self.type = type
            self.`default` = `default`
            self.`enum` = `enum`
        }
    }
}

extension Knock.Management.ChannelProviderSetting.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "integer": .integer
            case "number": .number
            case "object": .object
            case "array": .array
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .integer: "integer"
        case .number: "number"
        case .object: "object"
        case .array: "array"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ChannelProviderSetting {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case integer
        case number
        case object
        case array
        case other(String)
    }
}
