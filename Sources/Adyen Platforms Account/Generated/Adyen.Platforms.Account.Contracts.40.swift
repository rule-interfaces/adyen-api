public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct UpdateAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var updateAccountHolder: Adyen.Platforms.Account.Path.UpdateAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.UpdateAccountHolder {
    public func callAsFunction(
        accountHolderCode: String,
        accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails? = nil,
        description: String? = nil,
        legalEntity: AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction.LegalEntity? = nil,
        primaryCurrency: String? = nil,
        processingTier: Int32? = nil,
        verificationProfile: String? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.UpdateAccountHolderResponse {
        try await self.contract.updateAccountHolder(
            AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                accountHolderDetails: accountHolderDetails,
                description: description,
                legalEntity: legalEntity,
                primaryCurrency: primaryCurrency,
                processingTier: processingTier,
                verificationProfile: verificationProfile
            )
        ).body
    }

    public func reply(
        accountHolderCode: String,
        accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails? = nil,
        description: String? = nil,
        legalEntity: AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction.LegalEntity? = nil,
        primaryCurrency: String? = nil,
        processingTier: Int32? = nil,
        verificationProfile: String? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UpdateAccountHolderResponse> {
        try await self.contract.updateAccountHolder(
            AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                accountHolderDetails: accountHolderDetails,
                description: description,
                legalEntity: legalEntity,
                primaryCurrency: primaryCurrency,
                processingTier: processingTier,
                verificationProfile: verificationProfile
            )
        )
    }
}
