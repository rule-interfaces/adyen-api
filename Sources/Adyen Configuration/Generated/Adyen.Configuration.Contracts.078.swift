public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.AccountHolder {
    public struct TaxFormSummary: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path.AccountHolder {
    public var taxFormSummary: Adyen.Configuration.Path.AccountHolder.TaxFormSummary { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.AccountHolder.TaxFormSummary {
    public func get(formType: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TaxFormSummaryResponse {
        try await self.contract.accountHolders.taxFormSummary.get(id: self.id, AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Request.GetQuery(formType: formType))
    }
}
