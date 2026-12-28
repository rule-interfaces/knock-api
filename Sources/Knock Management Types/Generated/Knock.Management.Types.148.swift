public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSyncTarget: Hashable, Sendable, JSON.Coded {
        public var audienceKey: String?
        public var collection: String?

        public init(audienceKey: String? = nil, collection: String? = nil) {
            self.audienceKey = audienceKey
            self.collection = collection
        }
    }
}
