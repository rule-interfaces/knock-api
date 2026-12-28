public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MsTeams: MsTeams.Interface, Sendable {
        public protocol Interface {
            var channels: KnockContracts.API.V1.Providers.MsTeams.Channels { get }
            var authCheck: KnockContracts.API.V1.Providers.MsTeams.AuthCheck { get }
            var revokeAccess: KnockContracts.API.V1.Providers.MsTeams.RevokeAccess { get }
            var teams: KnockContracts.API.V1.Providers.MsTeams.Teams { get }
        }
    }
}

extension KnockContracts.API.V1.Providers.MsTeams: HTTP.Interface {}
