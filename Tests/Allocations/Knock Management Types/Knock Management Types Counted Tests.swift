#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import Email
    import IETF_RFC_3339
    import IETF_RFC_9562
    import JSON
    import Knock_Management
    import Testing

    extension Allocations {
        @Test
        func `A member and its user`() {
            let time = Coder.Text<IETF.RFC.`3339`.DateTime>("2024-05-22T12:00:00Z", read: { (_: String) throws(CancellationError) -> IETF.RFC.`3339`.DateTime in throw CancellationError() })
            let id = Coder.Text<IETF.RFC.`9562`.UUID>("05f6ed0c-0d1d-4d1f-9bd8-3c2f9f1c2d3e", read: { (_: String) throws(CancellationError) -> IETF.RFC.`9562`.UUID in throw CancellationError() })
            let email = Coder.Text<Email::Email.Address>("ian@example.com", read: { (_: String) throws(CancellationError) -> Email::Email.Address in throw CancellationError() })
            Self.record("Knock.Management.MemberUser.init(createdAt:email:id:updatedAt:avatarUrl:name:)", expected: 0) {
                Benchmark.consume(Knock.Management.MemberUser(createdAt: time, email: email, id: id, updatedAt: time))
            }
            let user = Knock.Management.MemberUser(createdAt: time, email: email, id: id, updatedAt: time)
            Self.record("Knock.Management.Member.init(createdAt:id:role:updatedAt:user:)", expected: 0) {
                Benchmark.consume(Knock.Management.Member(createdAt: time, id: id, role: .admin, updatedAt: time, user: user))
            }
        }

        @Test
        func `A choice read from a span`() {
            let bytes: [Byte] = #""a""#.utf8.map(Byte.init(bitPattern:))
            let choice = Knock.Management.Alternatives<String>(read: { _ in "a" }, write: { _ in .null })
            Self.record("Knock.Management.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try choice.parse(bytes.span))
                } catch {}
            }
        }
    }
#endif
