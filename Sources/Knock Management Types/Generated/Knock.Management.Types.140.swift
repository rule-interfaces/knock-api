public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var schemaKey: String
        public var schemaSemver: String
        public var schemaVariantKey: String
        public var jsonSchema: JSON?
        public var name: String?
        public var values: JSON?

        public init(ref: String, schemaKey: String, schemaSemver: String, schemaVariantKey: String, jsonSchema: JSON? = nil, name: String? = nil, values: JSON? = nil) {
            self.ref = ref
            self.schemaKey = schemaKey
            self.schemaSemver = schemaSemver
            self.schemaVariantKey = schemaVariantKey
            self.jsonSchema = jsonSchema
            self.name = name
            self.values = values
        }
    }
}
