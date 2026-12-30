public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenDocumentCollectorContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var crossBorderInvoices: AdyenDocumentCollectorContracts.API.CrossBorderInvoices { get }
        }
    }
}

extension AdyenDocumentCollectorContracts.API: HTTP.Interface {}
