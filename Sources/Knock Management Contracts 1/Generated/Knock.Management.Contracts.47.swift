public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func create(_ request: KnockManagementContracts1.V1.Assets.Uploads.Request.Create) async throws(Knock.Management.Failure) -> Knock.Management.AssetUpload
        }
    }
}

extension KnockManagementContracts1.V1.Assets.Uploads: HTTP.Interface {}

extension KnockManagementContracts1.V1.Assets.Uploads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/assets/uploads"
        HTTP.Body.json(KnockManagementContracts1.V1.Assets.Uploads.Request.Create.self)
    }
}

extension KnockManagementContracts1.V1.Assets.Uploads {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Assets.Uploads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contentLength: Int64
        public var mimeType: String
        public var filename: String?

        public init(contentLength: Int64, mimeType: String, filename: String? = nil) {
            self.contentLength = contentLength
            self.mimeType = mimeType
            self.filename = filename
        }
    }
}
