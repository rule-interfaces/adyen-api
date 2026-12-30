public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct Mandates: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var mandates: Adyen.Configuration.Path.Mandates { .init(contract: contract) }
}

extension Adyen.Configuration.Path.Mandates {
    public func list(balanceAccountId: String? = nil, paymentInstrumentId: String? = nil, cursor: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ListMandatesResponse {
        try await self.contract.mandates.list(AdyenConfigurationContracts.API.Mandates.Request.ListQuery(balanceAccountId: balanceAccountId, paymentInstrumentId: paymentInstrumentId, cursor: cursor))
    }
}
