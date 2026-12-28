public import IETF_RFC_9110

extension Knock {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, reason: String?, problems: [Problem])
        case unreachable
        case unreadable
    }
}
