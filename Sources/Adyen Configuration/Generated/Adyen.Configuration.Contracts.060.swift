public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstruments {
    public struct Reveal: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path.PaymentInstruments {
    public var reveal: Adyen.Configuration.Path.PaymentInstruments.Reveal { .init(contract: contract) }
}

extension Adyen.Configuration.Path.PaymentInstruments.Reveal {
    public func callAsFunction(encryptedKey: String, paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrumentRevealResponse {
        try await self.contract.paymentInstruments.reveal(
            AdyenConfigurationContracts.API.PaymentInstruments.Reveal.RequestValues.CallAsFunction(encryptedKey: encryptedKey, paymentInstrumentId: paymentInstrumentId)
        )
    }
}
