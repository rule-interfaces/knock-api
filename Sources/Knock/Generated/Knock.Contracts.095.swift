public import Knock_Types

extension Knock {
    public struct Path: Sendable {
        package let contract: KnockContracts.API

        public init(_ api: KnockContracts.API) { contract = api }
    }
}
