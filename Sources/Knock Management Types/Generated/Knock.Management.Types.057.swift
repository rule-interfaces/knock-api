public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadlessAccountChallenge: Hashable, Sendable, JSON.Coded {
        public let algorithm: Knock.Management.HeadlessAccountChallenge.Algorithm
        public var challenge: String
        public var difficulty: Int64
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(challenge: String, difficulty: Int64, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.challenge = challenge
            self.difficulty = difficulty
            self.expiresAt = expiresAt
            self.algorithm = .sha256
        }

        private init(algorithm: Knock.Management.HeadlessAccountChallenge.Algorithm, challenge: String, difficulty: Int64, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.algorithm = algorithm
            self.challenge = challenge
            self.difficulty = difficulty
            self.expiresAt = expiresAt
        }
    }
}

extension Knock.Management.HeadlessAccountChallenge.Algorithm {
    public var description: String { rawValue }
}

extension Knock.Management.HeadlessAccountChallenge {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sha256
    }
}
