public import Adyen_Legal_Entity_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenLegalEntityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Themes: Themes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.OnboardingThemes
            func get(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.OnboardingTheme
        }
    }
}

extension AdyenLegalEntityContracts.API.Themes: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.Themes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/themes"
    }
}

extension AdyenLegalEntityContracts.API.Themes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/themes"
        \.id
    }
}
