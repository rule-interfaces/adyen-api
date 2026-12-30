import Adyen_Balance_Control
import Testing

@Suite struct `Adyen.Balance.Control.Example Tests` {}

extension `Adyen.Balance.Control.Example Tests` {
    @Test
    func `the examples of Balance.Control are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Balance.Control.API.BalanceTransfers.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":3000},"fromMerchant":"SOURCE_MERCHANT_ACCOUNT","reference":"Your reference for the balance transfer.","toMerchant":"DESTINATION_MERCHANT_ACCOUNT","type":"adjustment"}"##
            ),
            "Balance.Control|Create balance transfer"
        )
        #expect(
            try Example.keeps(
                Adyen.Balance.Control.BalanceTransferResponse.self,
                ##"{"createdAt":"2025-10-27T07:06:15+00:00","pspReference":"993617895204576J"}"##
            ),
            "Balance.Control|Response code 200: balance transfer created."
        )
    }
}
