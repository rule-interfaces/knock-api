public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceCenterConfigData: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var rows: [Knock.PreferenceCenterConfigRow]
        public var title: String
        public var showAccountName: Bool?

        public init(body: String, rows: [Knock.PreferenceCenterConfigRow], title: String, showAccountName: Bool? = nil) {
            self.body = body
            self.rows = rows
            self.title = title
            self.showAccountName = showAccountName
        }
    }
}
