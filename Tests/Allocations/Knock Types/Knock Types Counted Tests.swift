#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import IETF_RFC_3339
    import IETF_RFC_9562
    import JSON
    import Knock
    import Testing

    extension Allocations {
        @Test
        func `Values with lists of identifiers and times`() {
            let ids: [Coder.Text<IETF.RFC.`9562`.UUID>] = []
            let logs: [String: Coder.Text<IETF.RFC.`3339`.DateTime>] = [:]
            Self.record("Knock.OneSignalChannelDataPlayerIdsOnly.init(playerIds:)", expected: 0) {
                Benchmark.consume(Knock.OneSignalChannelDataPlayerIdsOnly(playerIds: ids))
            }
            Self.record("Knock.GuidesResponse.init(entries:guideGroupDisplayLogs:guideGroups:ineligibleGuides:)", expected: 0) {
                Benchmark.consume(Knock.GuidesResponse(entries: [], guideGroupDisplayLogs: logs, guideGroups: [], ineligibleGuides: []))
            }
        }

        @Test
        func `A choice read from a span`() {
            let bytes: [Byte] = #""a""#.utf8.map(Byte.init(bitPattern:))
            let choice = Knock.Alternatives<String>(read: { _ in "a" }, write: { _ in .null })
            Self.record("Knock.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try choice.parse(bytes.span))
                } catch {}
            }
        }
    }
#endif
