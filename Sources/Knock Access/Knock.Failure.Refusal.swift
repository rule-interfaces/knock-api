import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Knock.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Knock.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Knock.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Knock.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Knock.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Knock.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code, reason: explanation?.message, problems: explanation?.problems ?? [])
    }

    public func serialize(_ output: Knock.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason, let problems) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil || !problems.isEmpty else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Knock.Failure.Explanation.coder.serialize(Knock.Failure.Explanation(code: code, message: reason, problems: problems), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Knock.Failure.Refusal: Swift.Equatable {}
extension Knock.Failure.Refusal: Swift.Hashable {}
