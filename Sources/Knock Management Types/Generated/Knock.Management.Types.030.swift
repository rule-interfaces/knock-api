public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelProvidersResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.ChannelProvider]

        public init(entries: [Knock.Management.ChannelProvider]) {
            self.entries = entries
        }
    }
}
