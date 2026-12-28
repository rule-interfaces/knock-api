public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeliveryLog: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: String
        public var insertedAt: String
        public var request: Knock.MessageDeliveryLogRequest
        public var response: Knock.MessageDeliveryLogResponse
        public var serviceName: String

        public init(
            typename: String,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: String,
            insertedAt: String,
            request: Knock.MessageDeliveryLogRequest,
            response: Knock.MessageDeliveryLogResponse,
            serviceName: String
        ) {
            self.typename = typename
            self.environmentId = environmentId
            self.id = id
            self.insertedAt = insertedAt
            self.request = request
            self.response = response
            self.serviceName = serviceName
        }
    }
}
