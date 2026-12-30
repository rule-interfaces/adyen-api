public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct ValidateBankAccountIdentification: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var validateBankAccountIdentification: Adyen.Configuration.Path.ValidateBankAccountIdentification { .init(contract: contract) }
}

extension Adyen.Configuration.Path.ValidateBankAccountIdentification {
    public func callAsFunction(
        accountIdentification: AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.AccountIdentification
    ) async throws(Adyen.Configuration.Failure) {
        try await self.contract.validateBankAccountIdentification(
            AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction(accountIdentification: accountIdentification)
        )
    }
}
