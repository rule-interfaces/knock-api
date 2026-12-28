public import Form
public import Form_Macros

extension Knock {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectReferenceForm: Hashable, Sendable, Form.Coded {
        public var collection: String?
        public var id: String?

        public init(collection: String? = nil, id: String? = nil) {
            self.collection = collection
            self.id = id
        }
    }
}
