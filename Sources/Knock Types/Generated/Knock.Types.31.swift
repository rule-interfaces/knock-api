public import JSON
public import JSON_Macros

extension Knock {
    public enum RecipientReference: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case objectReference(Knock.RecipientReference.ObjectReference)
        case other(JSON)
    }
}

extension Knock.RecipientReference {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .objectReference(try Knock.RecipientReference.ObjectReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .objectReference(let value): try Knock.RecipientReference.ObjectReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.RecipientReference {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectReference: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var id: String?

        public init(collection: String? = nil, id: String? = nil) {
            self.collection = collection
            self.id = id
        }
    }
}
