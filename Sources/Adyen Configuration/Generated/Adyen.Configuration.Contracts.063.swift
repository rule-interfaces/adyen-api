public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.Pins {
    public struct Reveal: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path.Pins {
    public var reveal: Adyen.Configuration.Path.Pins.Reveal { .init(contract: contract) }
}

extension Adyen.Configuration.Path.Pins.Reveal {
    public func callAsFunction(encryptedKey: String, paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RevealPinResponse {
        try await self.contract.pins.reveal(AdyenConfigurationContracts.API.Pins.Reveal.RequestValues.CallAsFunction(encryptedKey: encryptedKey, paymentInstrumentId: paymentInstrumentId))
    }
}
