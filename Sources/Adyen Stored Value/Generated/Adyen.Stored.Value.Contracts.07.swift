public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenStoredValueContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var changeStatus: AdyenStoredValueContracts.API.ChangeStatus { get }
            var checkBalance: AdyenStoredValueContracts.API.CheckBalance { get }
            var issue: AdyenStoredValueContracts.API.Issue { get }
            var load: AdyenStoredValueContracts.API.Load { get }
            var mergeBalance: AdyenStoredValueContracts.API.MergeBalance { get }
            var voidTransaction: AdyenStoredValueContracts.API.VoidTransaction { get }
        }
    }
}

extension AdyenStoredValueContracts.API: HTTP.Interface {}
