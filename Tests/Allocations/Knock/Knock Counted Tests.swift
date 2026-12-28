#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import IETF_RFC_9562
    import Knock
    import Testing

    extension Allocations {
        @Test
        func `Schedules changed by their identifiers`() {
            let ids: [Coder.Text<IETF.RFC.`9562`.UUID>] = []
            Self.record("KnockContracts.API.V1.Schedules.Request.Update.init(scheduleIds:actor:data:endingAt:repeats:scheduledAt:tenant:)", expected: 0) {
                Benchmark.consume(KnockContracts.API.V1.Schedules.Request.Update(scheduleIds: ids))
            }
            let api = Knock.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: nil) })
            let schedules = Knock.Path(api).v1.schedules
            Self.record("Knock.Path.V1.Schedules.update(scheduleIds:actor:data:endingAt:repeats:scheduledAt:tenant:)", expected: 15) { () async in
                do throws(Knock.Failure) {
                    Benchmark.consume(try await schedules.update(scheduleIds: ids))
                } catch {}
            }
        }
    }
#endif
