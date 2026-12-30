public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenLegalEntityContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var businessLines: AdyenLegalEntityContracts.API.BusinessLines { get }
            var documents: AdyenLegalEntityContracts.API.Documents { get }
            var legalEntities: AdyenLegalEntityContracts.API.LegalEntities { get }
            var themes: AdyenLegalEntityContracts.API.Themes { get }
            var transferInstruments: AdyenLegalEntityContracts.API.TransferInstruments { get }
        }
    }
}

extension AdyenLegalEntityContracts.API: HTTP.Interface {}
