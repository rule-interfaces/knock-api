public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct HeadlessAccountStatus: Hashable, Sendable, JSON.Coded {
        public var status: Knock.Management.HeadlessAccountStatus.Status
        public var usageLimits: Knock.Management.HeadlessAccountStatus.UsageLimits
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: Knock.Management.HeadlessAccountStatus.Status,
            usageLimits: Knock.Management.HeadlessAccountStatus.UsageLimits,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.usageLimits = usageLimits
            self.expiresAt = expiresAt
        }
    }
}

extension Knock.Management.HeadlessAccountStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "unclaimed": .unclaimed
            case "claimed": .claimed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .unclaimed: "unclaimed"
        case .claimed: "claimed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Knock.Management.HeadlessAccountStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case unclaimed
        case claimed
        case expired
        case other(String)
    }
}

extension Knock.Management.HeadlessAccountStatus {
    @Coded(keys: .snake)
    public struct UsageLimits: Hashable, Sendable, JSON.Coded {
        public var messageLimit: Int64?
        public var workflowRunLimit: Int64?

        public init(messageLimit: Int64? = nil, workflowRunLimit: Int64? = nil) {
            self.messageLimit = messageLimit
            self.workflowRunLimit = workflowRunLimit
        }
    }
}
