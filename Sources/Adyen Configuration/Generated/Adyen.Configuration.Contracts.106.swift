public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstrument {
    public struct TransactionRules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let paymentInstrumentId: String
    }
}

extension Adyen.Configuration.Path.PaymentInstrument {
    public var transactionRules: Adyen.Configuration.Path.PaymentInstrument.TransactionRules { .init(contract: contract, paymentInstrumentId: paymentInstrumentId) }
}

extension Adyen.Configuration.Path.PaymentInstrument.TransactionRules {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRulesResponse {
        try await self.contract.paymentInstruments.transactionRules.list(paymentInstrumentId: self.paymentInstrumentId)
    }
}
