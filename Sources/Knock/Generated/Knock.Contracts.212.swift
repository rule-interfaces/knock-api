public import Knock_Types

extension Knock.Path.V1 {
    public struct Audience: Sendable {
        package let contract: KnockContracts.API
        package let key: String
    }
}

extension Knock.Path.V1 {
    public func audience(_ key: String) -> Knock.Path.V1.Audience { .init(contract: contract, key: key) }
}
