#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Knock_Management_Types
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Knock.Management.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Knock.Management.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Knock.Management.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Knock.Management.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Knock.Management.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
