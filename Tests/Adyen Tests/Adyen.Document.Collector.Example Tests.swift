import Adyen_Document_Collector
import Testing

@Suite struct `Adyen.Document.Collector.Example Tests` {}

extension `Adyen.Document.Collector.Example Tests` {
    @Test
    func `the examples of Document.Collector are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Document.Collector.DocumentUploadResponse.self,
                ##"{"context":"paCbInvoice","fileName":"QRMJC25GDZRKDM92.pdf","merchantAccount":"YourMerchantAccount","pspReference":"QRMJC25GDZRKDM92"}"##
            ),
            "Document.Collector|upload-document-201"
        )
    }
}
