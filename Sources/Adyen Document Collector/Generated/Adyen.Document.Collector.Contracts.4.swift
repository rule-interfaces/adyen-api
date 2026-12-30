public import Adyen_Document_Collector_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Adyen.Document.Collector.Path {
    public struct CrossBorderInvoices: Sendable {
        package let contract: AdyenDocumentCollectorContracts.API
    }
}

extension Adyen.Document.Collector.Path {
    public var crossBorderInvoices: Adyen.Document.Collector.Path.CrossBorderInvoices { .init(contract: contract) }
}

extension Adyen.Document.Collector.Path.CrossBorderInvoices {
    public func create(file: HTTP.Body.Multipart.File, merchantAccount: String) async throws(Adyen.Document.Collector.Failure) -> Adyen.Document.Collector.DocumentUploadResponse {
        try await self.contract.crossBorderInvoices.create(AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create(file: file, merchantAccount: merchantAccount))
    }
}
