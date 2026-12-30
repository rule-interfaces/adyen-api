public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferRoutes: TransferRoutes.Interface, Sendable {
        public protocol Interface {
            var calculate: AdyenConfigurationContracts.API.TransferRoutes.Calculate { get }
        }
    }
}

extension AdyenConfigurationContracts.API.TransferRoutes: HTTP.Interface {}
