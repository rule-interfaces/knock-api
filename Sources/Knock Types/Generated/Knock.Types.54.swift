public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkflowRecipientRunsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Knock.WorkflowRecipientRun]
        public var pageInfo: Knock.PageInfo

        public init(items: [Knock.WorkflowRecipientRun], pageInfo: Knock.PageInfo) {
            self.items = items
            self.pageInfo = pageInfo
        }
    }
}
