public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetUpload: Hashable, Sendable, JSON.Coded {
        public var contentLength: Int64
        public var expiresIn: Int64
        public var key: String
        public var mimeType: String
        public var uploadUrl: String
        public var filename: String?

        public init(contentLength: Int64, expiresIn: Int64, key: String, mimeType: String, uploadUrl: String, filename: String? = nil) {
            self.contentLength = contentLength
            self.expiresIn = expiresIn
            self.key = key
            self.mimeType = mimeType
            self.uploadUrl = uploadUrl
            self.filename = filename
        }
    }
}
