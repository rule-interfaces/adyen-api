public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenDisputesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var acceptDispute: AdyenDisputesContracts.API.AcceptDispute { get }
            var defendDispute: AdyenDisputesContracts.API.DefendDispute { get }
            var deleteDisputeDefenseDocument: AdyenDisputesContracts.API.DeleteDisputeDefenseDocument { get }
            var retrieveApplicableDefenseReasons: AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons { get }
            var supplyDefenseDocument: AdyenDisputesContracts.API.SupplyDefenseDocument { get }
        }
    }
}

extension AdyenDisputesContracts.API: HTTP.Interface {}
