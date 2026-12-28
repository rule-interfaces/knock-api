import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        public var errors: [JSON]?

        public init(code: String? = nil, message: String? = nil, errors: [JSON]? = nil) {
            self.code = code
            self.message = message
            self.errors = errors
        }
    }
}

extension Knock.Failure.Explanation {
    public var problems: [Knock.Failure.Problem] {
        (errors ?? []).compactMap(Self.problem)
    }

    public init(code: String?, message: String?, problems: [Knock.Failure.Problem]) {
        self.init(code: code, message: message, errors: problems.isEmpty ? nil : problems.map(Self.value))
    }

    private static func problem(_ value: JSON) -> Knock.Failure.Problem? {
        if let message = text(value) { return Knock.Failure.Problem(message: message) }
        func member(_ key: String) -> String? {
            value.object?.first { $0.key == key }.flatMap { text($0.value) }
        }
        guard let message = member("message") else { return nil }
        return Knock.Failure.Problem(field: member("field"), message: message, type: member("type"))
    }

    private static func text(_ value: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: value)
        } catch {
            return nil
        }
    }

    private static func value(_ problem: Knock.Failure.Problem) -> JSON {
        guard problem.field != nil || problem.type != nil else { return .string(problem.message) }
        var members: [(String, JSON)] = []
        if let field = problem.field { members.append(("field", .string(field))) }
        members.append(("message", .string(problem.message)))
        if let type = problem.type { members.append(("type", .string(type))) }
        return .object(members)
    }
}
