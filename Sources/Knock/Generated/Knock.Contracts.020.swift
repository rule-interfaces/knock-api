public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KnockContracts.API.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var delete: KnockContracts.API.V1.Users.Bulk.Delete { get }
            var identify: KnockContracts.API.V1.Users.Bulk.Identify { get }
            var preferences: KnockContracts.API.V1.Users.Bulk.Preferences { get }
        }
    }
}

extension KnockContracts.API.V1.Users.Bulk: HTTP.Interface {}
