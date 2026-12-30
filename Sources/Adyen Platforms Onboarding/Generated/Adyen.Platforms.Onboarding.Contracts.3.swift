public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPlatformsOnboardingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var getOnboardingUrl: AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl { get }
            var getPciQuestionnaireUrl: AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl { get }
        }
    }
}

extension AdyenPlatformsOnboardingContracts.API: HTTP.Interface {}
