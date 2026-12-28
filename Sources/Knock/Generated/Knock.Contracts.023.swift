public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreferenceCenter: PreferenceCenter.Interface, Sendable {
        public protocol Interface {
            var config: KnockContracts.API.V1.Users.PreferenceCenter.Config { get }
            var signedUrl: KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl { get }
        }
    }
}

extension KnockContracts.API.V1.Users.PreferenceCenter: HTTP.Interface {}
