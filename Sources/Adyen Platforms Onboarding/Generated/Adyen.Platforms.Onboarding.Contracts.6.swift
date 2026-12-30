public import Adyen_Platforms_Onboarding_Types

extension Adyen.Platforms.Onboarding.Path {
    public struct GetPciQuestionnaireUrl: Sendable {
        package let contract: AdyenPlatformsOnboardingContracts.API
    }
}

extension Adyen.Platforms.Onboarding.Path {
    public var getPciQuestionnaireUrl: Adyen.Platforms.Onboarding.Path.GetPciQuestionnaireUrl { .init(contract: contract) }
}

extension Adyen.Platforms.Onboarding.Path.GetPciQuestionnaireUrl {
    public func callAsFunction(accountHolderCode: String, returnUrl: String? = nil) async throws(Adyen.Platforms.Onboarding.Failure) -> Adyen.Platforms.Onboarding.GetPciUrlResponse {
        try await self.contract.getPciQuestionnaireUrl(
            AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, returnUrl: returnUrl)
        )
    }
}
