public import Adyen_Platforms_Fund
public import HTTP
public import HTTP_Router

extension Adyen.Platforms.Fund.API {
    public enum Laws {}
}

extension Adyen.Platforms.Fund.API.Laws {
    public static func reads(_ call: Adyen.Platforms.Fund.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Platforms.Fund.API.router)
    }
}
