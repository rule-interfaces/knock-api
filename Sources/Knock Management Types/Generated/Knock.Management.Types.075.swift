public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSchema: Hashable, Sendable, JSON.Coded {
        public var itemType: Knock.Management.ItemSchema.ItemType
        public var properties: [Knock.Management.ItemSchemaProperty]
        public var itemId: String?

        public init(itemType: Knock.Management.ItemSchema.ItemType, properties: [Knock.Management.ItemSchemaProperty], itemId: String? = nil) {
            self.itemType = itemType
            self.properties = properties
            self.itemId = itemId
        }
    }
}

extension Knock.Management.ItemSchema.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "tenant": .tenant
            case "object": .object
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .tenant: "tenant"
        case .object: "object"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ItemSchema {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case tenant
        case object
        case other(String)
    }
}
