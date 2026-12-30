public import Adyen_Document_Collector_Types

extension Adyen.Document.Collector {
    public struct Path: Sendable {
        package let contract: AdyenDocumentCollectorContracts.API

        public init(_ api: AdyenDocumentCollectorContracts.API) { contract = api }
    }
}
