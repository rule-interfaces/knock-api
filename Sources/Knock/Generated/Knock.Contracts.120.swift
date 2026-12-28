public import Knock_Types

extension Knock.Path.V1.Providers {
    public struct MsTeams: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Providers {
    public var msTeams: Knock.Path.V1.Providers.MsTeams { .init(contract: contract) }
}
