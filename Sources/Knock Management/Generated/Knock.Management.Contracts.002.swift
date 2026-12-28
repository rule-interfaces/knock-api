public import HTTP
public import HTTP_Router_Interface
public import Interface
import Knock_Management_Contracts_1
import Knock_Management_Contracts_2

extension KnockManagementContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: KnockManagementContracts.API.V1 { get }
        }
    }
}

extension KnockManagementContracts.API: HTTP.Interface {}
