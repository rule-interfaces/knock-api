public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var collection: String
        public var id: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: JSON?

        public init(
            typename: String,
            collection: String,
            id: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            properties: JSON? = nil
        ) {
            self.typename = typename
            self.collection = collection
            self.id = id
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.properties = properties
        }
    }
}
