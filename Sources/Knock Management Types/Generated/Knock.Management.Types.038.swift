public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asset: Hashable, Sendable, JSON.Coded {
        public var assetType: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var mimeType: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var filename: String?

        public init(
            assetType: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            mimeType: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            filename: String? = nil
        ) {
            self.assetType = assetType
            self.createdAt = createdAt
            self.id = id
            self.mimeType = mimeType
            self.updatedAt = updatedAt
            self.url = url
            self.filename = filename
        }
    }
}
