public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSyncChangeTracking: Hashable, Sendable, JSON.Coded {
        public var isDeletedColumn: String?
        public var lastModifiedColumn: String?

        public init(isDeletedColumn: String? = nil, lastModifiedColumn: String? = nil) {
            self.isDeletedColumn = isDeletedColumn
            self.lastModifiedColumn = lastModifiedColumn
        }
    }
}
