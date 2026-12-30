public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstrumentGroup {
    public struct TransactionRules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path.PaymentInstrumentGroup {
    public var transactionRules: Adyen.Configuration.Path.PaymentInstrumentGroup.TransactionRules { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.PaymentInstrumentGroup.TransactionRules {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRulesResponse { try await self.contract.paymentInstrumentGroups.transactionRules.list(id: self.id) }
}
