public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceCategoriesResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.PreferenceCategory]

        public init(entries: [Knock.Management.PreferenceCategory]) {
            self.entries = entries
        }
    }
}
