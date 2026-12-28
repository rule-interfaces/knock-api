public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadlessAccount: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let status: Knock.Management.HeadlessAccount.Status
        public var token: String

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, token: String) {
            self.expiresAt = expiresAt
            self.token = token
            self.status = .provisioning
        }

        private init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, status: Knock.Management.HeadlessAccount.Status, token: String) {
            self.expiresAt = expiresAt
            self.status = status
            self.token = token
        }
    }
}

extension Knock.Management.HeadlessAccount.Status {
    public var description: String { rawValue }
}

extension Knock.Management.HeadlessAccount {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case provisioning
    }
}
