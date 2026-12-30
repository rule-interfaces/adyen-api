public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstrument {
    public struct Reveal: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let paymentInstrumentId: String
    }
}

extension Adyen.Configuration.Path.PaymentInstrument {
    public var reveal: Adyen.Configuration.Path.PaymentInstrument.Reveal { .init(contract: contract, paymentInstrumentId: paymentInstrumentId) }
}

extension Adyen.Configuration.Path.PaymentInstrument.Reveal {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrumentRevealInfo {
        try await self.contract.paymentInstruments.reveal.get(paymentInstrumentId: self.paymentInstrumentId)
    }
}
