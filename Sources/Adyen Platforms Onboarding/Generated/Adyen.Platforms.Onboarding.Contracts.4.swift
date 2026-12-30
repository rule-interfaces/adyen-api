public import Adyen_Platforms_Onboarding_Types

extension Adyen.Platforms.Onboarding {
    public struct Path: Sendable {
        package let contract: AdyenPlatformsOnboardingContracts.API

        public init(_ api: AdyenPlatformsOnboardingContracts.API) { contract = api }
    }
}
