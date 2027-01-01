public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceLogAction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var actionParameters: JSON?
        public var actionPayload: JSON?
        public var actionResult: JSON?
        public var actionStatus: String?
        public var actionType: String?
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            actionParameters: JSON? = nil,
            actionPayload: JSON? = nil,
            actionResult: JSON? = nil,
            actionStatus: String? = nil,
            actionType: String? = nil,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.actionParameters = actionParameters
            self.actionPayload = actionPayload
            self.actionResult = actionResult
            self.actionStatus = actionStatus
            self.actionType = actionType
            self.insertedAt = insertedAt
        }
    }
}
