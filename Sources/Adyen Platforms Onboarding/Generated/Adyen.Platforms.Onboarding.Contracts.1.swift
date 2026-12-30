public import Adyen_Platforms_Onboarding_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsOnboardingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetOnboardingUrl: GetOnboardingUrl.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Onboarding.Failure) -> Adyen.Platforms.Onboarding.GetOnboardingUrlResponse
        }
    }
}

extension AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl: HTTP.Interface {}

extension AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Hop/v6/getOnboardingUrl"
        HTTP.Body.json(AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl {
    public enum RequestValues {}
}

extension AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("collectInformation")
        public var collectInformation: Adyen.Platforms.Onboarding.CollectInformation?
        @Named("editMode")
        public var editMode: Bool?
        @Named("mobileOAuthCallbackUrl")
        public var mobileOAuthCallbackUrl: String?
        @Named("platformName")
        public var platformName: String?
        @Named("returnUrl")
        public var returnUrl: String?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("showPages")
        public var showPages: Adyen.Platforms.Onboarding.ShowPages?

        public init(
            accountHolderCode: String,
            collectInformation: Adyen.Platforms.Onboarding.CollectInformation? = nil,
            editMode: Bool? = nil,
            mobileOAuthCallbackUrl: String? = nil,
            platformName: String? = nil,
            returnUrl: String? = nil,
            shopperLocale: String? = nil,
            showPages: Adyen.Platforms.Onboarding.ShowPages? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.collectInformation = collectInformation
            self.editMode = editMode
            self.mobileOAuthCallbackUrl = mobileOAuthCallbackUrl
            self.platformName = platformName
            self.returnUrl = returnUrl
            self.shopperLocale = shopperLocale
            self.showPages = showPages
        }
    }
}
