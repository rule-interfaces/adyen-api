public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenBinLookupContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var get3dsAvailability: AdyenBinLookupContracts.API.Get3dsAvailability { get }
            var getCostEstimate: AdyenBinLookupContracts.API.GetCostEstimate { get }
        }
    }
}

extension AdyenBinLookupContracts.API: HTTP.Interface {}
