public import Adyen_Platforms_Account_Types

extension Adyen.Platforms.Account.Path {
    public struct GetTaxForm: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var getTaxForm: Adyen.Platforms.Account.Path.GetTaxForm { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.GetTaxForm {
    public func callAsFunction(accountHolderCode: String, formType: String, year: Int32) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GetTaxFormResponse {
        try await self.contract.getTaxForm(AdyenPlatformsAccountContracts.API.GetTaxForm.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, formType: formType, year: year))
    }
}
