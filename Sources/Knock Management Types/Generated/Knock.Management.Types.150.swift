public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSchemaProperty: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var description: String?
        public var itemType: String?
        public var previewText: String?
        public var type: String?
        public var visible: Bool?

        public init(key: String, description: String? = nil, itemType: String? = nil, previewText: String? = nil, type: String? = nil, visible: Bool? = nil) {
            self.key = key
            self.description = description
            self.itemType = itemType
            self.previewText = previewText
            self.type = type
            self.visible = visible
        }
    }
}
