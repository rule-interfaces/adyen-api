public import Adyen_Platforms_Onboarding_Types

extension Adyen.Platforms.Onboarding.Path {
    public struct GetOnboardingUrl: Sendable {
        package let contract: AdyenPlatformsOnboardingContracts.API
    }
}

extension Adyen.Platforms.Onboarding.Path {
    public var getOnboardingUrl: Adyen.Platforms.Onboarding.Path.GetOnboardingUrl { .init(contract: contract) }
}

extension Adyen.Platforms.Onboarding.Path.GetOnboardingUrl {
    public func callAsFunction(
        accountHolderCode: String,
        collectInformation: Adyen.Platforms.Onboarding.CollectInformation? = nil,
        editMode: Bool? = nil,
        mobileOAuthCallbackUrl: String? = nil,
        platformName: String? = nil,
        returnUrl: String? = nil,
        shopperLocale: String? = nil,
        showPages: Adyen.Platforms.Onboarding.ShowPages? = nil
    ) async throws(Adyen.Platforms.Onboarding.Failure) -> Adyen.Platforms.Onboarding.GetOnboardingUrlResponse {
        try await self.contract.getOnboardingUrl(
            AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                collectInformation: collectInformation,
                editMode: editMode,
                mobileOAuthCallbackUrl: mobileOAuthCallbackUrl,
                platformName: platformName,
                returnUrl: returnUrl,
                shopperLocale: shopperLocale,
                showPages: showPages
            )
        )
    }
}
