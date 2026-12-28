public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            var revokeAccess: KnockContracts.API.V1.Providers.Slack.RevokeAccess { get }
            var authCheck: KnockContracts.API.V1.Providers.Slack.AuthCheck { get }
            var channels: KnockContracts.API.V1.Providers.Slack.Channels { get }
        }
    }
}

extension KnockContracts.API.V1.Providers.Slack: HTTP.Interface {}
