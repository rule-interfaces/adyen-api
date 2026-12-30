public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstrument {
    public struct NetworkTokenActivationData: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let paymentInstrumentId: String
    }
}

extension Adyen.Configuration.Path.PaymentInstrument {
    public var networkTokenActivationData: Adyen.Configuration.Path.PaymentInstrument.NetworkTokenActivationData { .init(contract: contract, paymentInstrumentId: paymentInstrumentId) }
}

extension Adyen.Configuration.Path.PaymentInstrument.NetworkTokenActivationData {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.NetworkTokenActivationDataResponse {
        try await self.contract.paymentInstruments.networkTokenActivationData.get(paymentInstrumentId: self.paymentInstrumentId)
    }

    public func create(sdkOutput: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.NetworkTokenActivationDataResponse {
        try await self.contract.paymentInstruments.networkTokenActivationData.create(
            paymentInstrumentId: self.paymentInstrumentId,
            AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Request.Create(sdkOutput: sdkOutput)
        )
    }
}
