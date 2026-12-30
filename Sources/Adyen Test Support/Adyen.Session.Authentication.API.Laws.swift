public import Adyen_Session_Authentication
public import HTTP
public import HTTP_Router

extension Adyen.Session.Authentication.API {
    public enum Laws {}
}

extension Adyen.Session.Authentication.API.Laws {
    public static func reads(_ call: Adyen.Session.Authentication.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Session.Authentication.API.router)
    }
}
