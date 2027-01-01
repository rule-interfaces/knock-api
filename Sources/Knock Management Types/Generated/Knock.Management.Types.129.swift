public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceLog: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var id: String
        public var actions: [Knock.Management.SourceLogAction]?
        public var data: JSON?
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var preprocessOutput: JSON?
        public var source: String?
        public var verificationStatus: String?

        public init(
            event: String,
            id: String,
            actions: [Knock.Management.SourceLogAction]? = nil,
            data: JSON? = nil,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            preprocessOutput: JSON? = nil,
            source: String? = nil,
            verificationStatus: String? = nil
        ) {
            self.event = event
            self.id = id
            self.actions = actions
            self.data = data
            self.insertedAt = insertedAt
            self.preprocessOutput = preprocessOutput
            self.source = source
            self.verificationStatus = verificationStatus
        }
    }
}
