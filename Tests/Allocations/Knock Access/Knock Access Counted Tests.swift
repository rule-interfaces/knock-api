#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Knock_Access
    import Testing

    extension Allocations {
        @Test
        func `A refusal's words from its problems`() {
            Self.record("Knock.Failure.Explanation.init(code:message:problems:)", expected: 0) {
                Benchmark.consume(Knock.Failure.Explanation(code: "invalid_params", message: "no name", problems: []))
            }
        }
    }
#endif
