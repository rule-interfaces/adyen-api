public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.Pins {
    public struct Change: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path.Pins {
    public var change: Adyen.Configuration.Path.Pins.Change { .init(contract: contract) }
}

extension Adyen.Configuration.Path.Pins.Change {
    public func callAsFunction(
        encryptedKey: String,
        encryptedPinBlock: String,
        paymentInstrumentId: String,
        token: String
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PinChangeResponse {
        try await self.contract.pins.change(
            AdyenConfigurationContracts.API.Pins.Change.RequestValues.CallAsFunction(
                encryptedKey: encryptedKey,
                encryptedPinBlock: encryptedPinBlock,
                paymentInstrumentId: paymentInstrumentId,
                token: token
            )
        )
    }
}
