public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadlessAccountClaim: Hashable, Sendable, JSON.Coded {
        public var claimUrl: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userCode: String

        public init(claimUrl: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, userCode: String) {
            self.claimUrl = claimUrl
            self.expiresAt = expiresAt
            self.userCode = userCode
        }
    }
}
