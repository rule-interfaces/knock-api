public import Knock_Types

extension Knock.Path.V1.User.PreferenceCenter {
    public struct SignedUrl: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.PreferenceCenter {
    public var signedUrl: Knock.Path.V1.User.PreferenceCenter.SignedUrl { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.PreferenceCenter.SignedUrl {
    public func create() async throws(Knock.Failure) -> Knock.PreferenceCenterSignedUrlResponse { try await self.contract.v1.users.preferenceCenter.signedUrl.create(userId: self.userId) }
}
