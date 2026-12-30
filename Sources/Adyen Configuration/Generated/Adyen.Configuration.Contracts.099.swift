public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct PaymentInstrumentGroup: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path {
    public func paymentInstrumentGroup(_ id: String) -> Adyen.Configuration.Path.PaymentInstrumentGroup { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.PaymentInstrumentGroup {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrumentGroup { try await self.contract.paymentInstrumentGroups.get(id: self.id) }
}
