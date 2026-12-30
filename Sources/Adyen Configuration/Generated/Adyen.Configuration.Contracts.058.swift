public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct PaymentInstrumentGroups: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var paymentInstrumentGroups: Adyen.Configuration.Path.PaymentInstrumentGroups { .init(contract: contract) }
}

extension Adyen.Configuration.Path.PaymentInstrumentGroups {
    public func create(
        balancePlatform: String,
        txVariant: String,
        description: String? = nil,
        properties: [String: String]? = nil,
        reference: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrumentGroup {
        try await self.contract.paymentInstrumentGroups.create(
            AdyenConfigurationContracts.API.PaymentInstrumentGroups.Request.Create(
                balancePlatform: balancePlatform,
                txVariant: txVariant,
                description: description,
                properties: properties,
                reference: reference
            )
        )
    }
}
