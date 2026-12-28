public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseSyncRun: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Knock.Management.WarehouseSyncRun.Status
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Knock.Management.WarehouseSyncRun.Error?
        public var loadId: String?
        public var recordsErrored: Int64?
        public var recordsProcessed: Int64?
        public var rowsApplied: Int64?
        public var rowsFailed: Int64?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            status: Knock.Management.WarehouseSyncRun.Status,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Knock.Management.WarehouseSyncRun.Error? = nil,
            loadId: String? = nil,
            recordsErrored: Int64? = nil,
            recordsProcessed: Int64? = nil,
            rowsApplied: Int64? = nil,
            rowsFailed: Int64? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.endedAt = endedAt
            self.error = error
            self.loadId = loadId
            self.recordsErrored = recordsErrored
            self.recordsProcessed = recordsProcessed
            self.rowsApplied = rowsApplied
            self.rowsFailed = rowsFailed
            self.startedAt = startedAt
            self.submittedAt = submittedAt
        }
    }
}

extension Knock.Management.WarehouseSyncRun.Error.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extract": .extract
            case "load": .load
            case "apply": .apply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extract: "extract"
        case .load: "load"
        case .apply: "apply"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSyncRun.Error {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extract
        case load
        case apply
        case other(String)
    }
}

extension Knock.Management.WarehouseSyncRun.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            case "completed_with_errors": .completedWithErrors
            case "failed": .failed
            case "did_not_finish": .didNotFinish
            case "system_issue": .systemIssue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .completedWithErrors: "completed_with_errors"
        case .failed: "failed"
        case .didNotFinish: "did_not_finish"
        case .systemIssue: "system_issue"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WarehouseSyncRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var stage: Knock.Management.WarehouseSyncRun.Error.Stage?

        public init(message: String? = nil, stage: Knock.Management.WarehouseSyncRun.Error.Stage? = nil) {
            self.message = message
            self.stage = stage
        }
    }
}

extension Knock.Management.WarehouseSyncRun {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case completedWithErrors
        case failed
        case didNotFinish
        case systemIssue
        case other(String)
    }
}
