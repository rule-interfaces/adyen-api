public import Adyen_Management_Contracts_1
public import Adyen_Management_Contracts_2
public import Adyen_Management_Contracts_3
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenManagementContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var companies: AdyenManagementContracts1.Companies { get }
            var me: AdyenManagementContracts1.Me { get }
            var merchants: AdyenManagementContracts2.Merchants { get }
            var stores: AdyenManagementContracts3.Stores { get }
            var terminals: AdyenManagementContracts3.Terminals { get }
        }
    }
}

extension AdyenManagementContracts.API: HTTP.Interface {}

extension AdyenManagementContracts.API {
    public typealias Companies = AdyenManagementContracts1.Companies
}

extension AdyenManagementContracts.API {
    public typealias Me = AdyenManagementContracts1.Me
}

extension AdyenManagementContracts.API {
    public typealias Merchants = AdyenManagementContracts2.Merchants
}

extension AdyenManagementContracts.API {
    public typealias Stores = AdyenManagementContracts3.Stores
}

extension AdyenManagementContracts.API {
    public typealias Terminals = AdyenManagementContracts3.Terminals
}
