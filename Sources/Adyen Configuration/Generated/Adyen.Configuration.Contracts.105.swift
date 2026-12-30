public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstrument {
    public struct NetworkTokens: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let paymentInstrumentId: String
    }
}

extension Adyen.Configuration.Path.PaymentInstrument {
    public var networkTokens: Adyen.Configuration.Path.PaymentInstrument.NetworkTokens { .init(contract: contract, paymentInstrumentId: paymentInstrumentId) }
}

extension Adyen.Configuration.Path.PaymentInstrument.NetworkTokens {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ListNetworkTokensResponse {
        try await self.contract.paymentInstruments.networkTokens.list(paymentInstrumentId: self.paymentInstrumentId)
    }
}
