public import Adyen_Platforms_Account
public import HTTP
public import HTTP_Router

extension Adyen.Platforms.Account.API {
    public enum Laws {}
}

extension Adyen.Platforms.Account.API.Laws {
    public static func reads(_ call: Adyen.Platforms.Account.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Platforms.Account.API.router)
    }
}
