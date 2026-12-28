public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperation: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var estimatedTotalRows: Int64
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var processedRows: Int64
        public var status: Knock.BulkOperation.Status
        public var successCount: Int64
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errorCount: Int64?
        public var errorItems: [Knock.BulkOperation.ErrorItems]?
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var progressPath: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            typename: String,
            estimatedTotalRows: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            processedRows: Int64,
            status: Knock.BulkOperation.Status,
            successCount: Int64,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorCount: Int64? = nil,
            errorItems: [Knock.BulkOperation.ErrorItems]? = nil,
            failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            progressPath: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.typename = typename
            self.estimatedTotalRows = estimatedTotalRows
            self.id = id
            self.insertedAt = insertedAt
            self.name = name
            self.processedRows = processedRows
            self.status = status
            self.successCount = successCount
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.errorCount = errorCount
            self.errorItems = errorItems
            self.failedAt = failedAt
            self.progressPath = progressPath
            self.startedAt = startedAt
        }
    }
}

extension Knock.BulkOperation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Knock.BulkOperation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var collection: String?

        public init(id: String, collection: String? = nil) {
            self.id = id
            self.collection = collection
        }
    }
}

extension Knock.BulkOperation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case processing
        case completed
        case failed
        case other(String)
    }
}
