public import Adyen_Platforms_Onboarding
public import HTTP
public import HTTP_Router

extension Adyen.Platforms.Onboarding.API {
    public enum Laws {}
}

extension Adyen.Platforms.Onboarding.API.Laws {
    public static func reads(_ call: Adyen.Platforms.Onboarding.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Platforms.Onboarding.API.router)
    }
}
