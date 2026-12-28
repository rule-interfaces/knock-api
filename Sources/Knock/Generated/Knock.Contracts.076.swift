public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var msTeams: KnockContracts.API.V1.Providers.MsTeams { get }
            var slack: KnockContracts.API.V1.Providers.Slack { get }
        }
    }
}

extension KnockContracts.API.V1.Providers: HTTP.Interface {}
