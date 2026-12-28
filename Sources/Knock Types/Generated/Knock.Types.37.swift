public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var object: Knock.Object
        public var recipient: Knock.Recipient
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var properties: JSON?

        public init(
            typename: String,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            object: Knock.Object,
            recipient: Knock.Recipient,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            properties: JSON? = nil
        ) {
            self.typename = typename
            self.insertedAt = insertedAt
            self.object = object
            self.recipient = recipient
            self.updatedAt = updatedAt
            self.properties = properties
        }
    }
}
