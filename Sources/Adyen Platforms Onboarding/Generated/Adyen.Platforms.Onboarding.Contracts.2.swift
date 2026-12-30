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
    public struct GetPciQuestionnaireUrl: GetPciQuestionnaireUrl.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Onboarding.Failure) -> Adyen.Platforms.Onboarding.GetPciUrlResponse
        }
    }
}

extension AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl: HTTP.Interface {}

extension AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Hop/v6/getPciQuestionnaireUrl"
        HTTP.Body.json(AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl {
    public enum RequestValues {}
}

extension AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("returnUrl")
        public var returnUrl: String?

        public init(accountHolderCode: String, returnUrl: String? = nil) {
            self.accountHolderCode = accountHolderCode
            self.returnUrl = returnUrl
        }
    }
}
