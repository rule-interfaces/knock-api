public import Knock_Management_Types

extension Knock.Management {
    public struct Path: Sendable {
        package let contract: KnockManagementContracts.API

        public init(_ api: KnockManagementContracts.API) { contract = api }
    }
}
