public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.AccountHolder {
    public struct TaxForms: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path.AccountHolder {
    public var taxForms: Adyen.Configuration.Path.AccountHolder.TaxForms { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.AccountHolder.TaxForms {
    public func get(
        formType: AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery.FormType,
        year: Int32,
        legalEntityId: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GetTaxFormResponse {
        try await self.contract.accountHolders.taxForms.get(
            id: self.id,
            AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery(formType: formType, year: year, legalEntityId: legalEntityId)
        )
    }
}
