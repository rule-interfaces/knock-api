public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var users: KnockContracts.API.V1.Users { get }
            var integrations: KnockContracts.API.V1.Integrations { get }
            var workflows: KnockContracts.API.V1.Workflows { get }
            var objects: KnockContracts.API.V1.Objects { get }
            var messages: KnockContracts.API.V1.Messages { get }
            var providers: KnockContracts.API.V1.Providers { get }
            var tenants: KnockContracts.API.V1.Tenants { get }
            var notify: KnockContracts.API.V1.Notify { get }
            var workflowRecipientRuns: KnockContracts.API.V1.WorkflowRecipientRuns { get }
            var audiences: KnockContracts.API.V1.Audiences { get }
            var schedules: KnockContracts.API.V1.Schedules { get }
            var channels: KnockContracts.API.V1.Channels { get }
            var bulkOperations: KnockContracts.API.V1.BulkOperations { get }
        }
    }
}

extension KnockContracts.API.V1: HTTP.Interface {}
