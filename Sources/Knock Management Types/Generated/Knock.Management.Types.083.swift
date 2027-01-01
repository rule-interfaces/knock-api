public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiLog: Hashable, Sendable, JSON.Coded {
        public var idempotentReplayed: Bool
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var request: Knock.Management.ApiLog.Request
        public var requestId: String
        public var response: Knock.Management.ApiLog.Response
        public var idempotencyKey: String?
        public var metadata: Knock.Management.ApiLog.Metadata?
        public var originalRequestId: String?
        public var statusCode: Int64?

        public init(
            idempotentReplayed: Bool,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            request: Knock.Management.ApiLog.Request,
            requestId: String,
            response: Knock.Management.ApiLog.Response,
            idempotencyKey: String? = nil,
            metadata: Knock.Management.ApiLog.Metadata? = nil,
            originalRequestId: String? = nil,
            statusCode: Int64? = nil
        ) {
            self.idempotentReplayed = idempotentReplayed
            self.insertedAt = insertedAt
            self.request = request
            self.requestId = requestId
            self.response = response
            self.idempotencyKey = idempotencyKey
            self.metadata = metadata
            self.originalRequestId = originalRequestId
            self.statusCode = statusCode
        }
    }
}

extension Knock.Management.ApiLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var workflowRunCount: Int64
        public var workflowRunCurrentErrorCount: Int64
        public var workflowRunErrorCount: Int64

        public init(workflowRunCount: Int64, workflowRunCurrentErrorCount: Int64, workflowRunErrorCount: Int64) {
            self.workflowRunCount = workflowRunCount
            self.workflowRunCurrentErrorCount = workflowRunCurrentErrorCount
            self.workflowRunErrorCount = workflowRunErrorCount
        }
    }
}

extension Knock.Management.ApiLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var body: JSON?
        public var headers: [String: String]?
        public var method: String?
        public var path: String?
        public var pathParams: JSON?
        public var queryParams: JSON?
        public var url: String?

        public init(body: JSON? = nil, headers: [String: String]? = nil, method: String? = nil, path: String? = nil, pathParams: JSON? = nil, queryParams: JSON? = nil, url: String? = nil) {
            self.body = body
            self.headers = headers
            self.method = method
            self.path = path
            self.pathParams = pathParams
            self.queryParams = queryParams
            self.url = url
        }
    }
}

extension Knock.Management.ApiLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: JSON?
        public var headers: [String: String]?

        public init(body: JSON? = nil, headers: [String: String]? = nil) {
            self.body = body
            self.headers = headers
        }
    }
}
