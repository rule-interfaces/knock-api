public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceRehearseResponse: Hashable, Sendable, JSON.Coded {
        public var actionLogsCount: Int64
        public var failedActionLogsCount: Int64
        public var status: Knock.Management.SourceRehearseResponse.Status
        public var successfulActionLogsCount: Int64
        public var errors: [Knock.Management.SourceRehearseResponse.Errors]?
        public var logId: String?

        public init(
            actionLogsCount: Int64,
            failedActionLogsCount: Int64,
            status: Knock.Management.SourceRehearseResponse.Status,
            successfulActionLogsCount: Int64,
            errors: [Knock.Management.SourceRehearseResponse.Errors]? = nil,
            logId: String? = nil
        ) {
            self.actionLogsCount = actionLogsCount
            self.failedActionLogsCount = failedActionLogsCount
            self.status = status
            self.successfulActionLogsCount = successfulActionLogsCount
            self.errors = errors
            self.logId = logId
        }
    }
}

extension Knock.Management.SourceRehearseResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Knock.Management.SourceRehearseResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var message: String

        public init(field: String, message: String) {
            self.field = field
            self.message = message
        }
    }
}

extension Knock.Management.SourceRehearseResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case error
        case other(String)
    }
}
