public import JSON
public import JSON_Macros

extension Knock.Management {
    public enum RecipientReference: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case objectRecipientReference(Knock.Management.RecipientReference.ObjectRecipientReference)
        case other(JSON)
    }
}

extension Knock.Management.RecipientReference {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["id", "collection"]) {
                    return .objectRecipientReference(try Knock.Management.RecipientReference.ObjectRecipientReference.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .objectRecipientReference(let value): try Knock.Management.RecipientReference.ObjectRecipientReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.RecipientReference {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectRecipientReference: Hashable, Sendable, JSON.Coded {
        public var collection: String
        public var id: String

        public init(collection: String, id: String) {
            self.collection = collection
            self.id = id
        }
    }
}
