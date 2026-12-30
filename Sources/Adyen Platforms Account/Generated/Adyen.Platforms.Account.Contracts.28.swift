public import Adyen_Platforms_Account_Types

extension Adyen.Platforms.Account.Path {
    public struct CreateAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var createAccountHolder: Adyen.Platforms.Account.Path.CreateAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.CreateAccountHolder {
    public func callAsFunction(
        accountHolderCode: String,
        accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails,
        legalEntity: AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction.LegalEntity,
        createDefaultAccount: Bool? = nil,
        description: String? = nil,
        primaryCurrency: String? = nil,
        processingTier: Int32? = nil,
        verificationProfile: String? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.CreateAccountHolderResponse {
        try await self.contract.createAccountHolder(
            AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                accountHolderDetails: accountHolderDetails,
                legalEntity: legalEntity,
                createDefaultAccount: createDefaultAccount,
                description: description,
                primaryCurrency: primaryCurrency,
                processingTier: processingTier,
                verificationProfile: verificationProfile
            )
        )
    }
}
