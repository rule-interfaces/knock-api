public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateItemSchemaResponse: Hashable, Sendable, JSON.Coded {
        public var requiredPermissions: [String]
        public var valid: Bool

        public init(requiredPermissions: [String], valid: Bool) {
            self.requiredPermissions = requiredPermissions
            self.valid = valid
        }
    }
}
