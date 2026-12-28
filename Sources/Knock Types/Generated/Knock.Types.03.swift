public import Form
public import Form_Macros

extension Knock {
    public indirect enum RecipientReferenceForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case objectReference(Knock.RecipientReferenceForm.ObjectReference)
    }
}

extension Knock.RecipientReferenceForm {
    public static var fields: Knock.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.read(Knock.RecipientReferenceForm.ObjectReference.fields, node) { return .objectReference(value) }
                if let value = Knock.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .objectReference(let value): try Knock.RecipientReferenceForm.ObjectReference.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension Knock.RecipientReferenceForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectReference: Hashable, Sendable, Form.Coded {
        public var collection: String?
        public var id: String?

        public init(collection: String? = nil, id: String? = nil) {
            self.collection = collection
            self.id = id
        }
    }
}
