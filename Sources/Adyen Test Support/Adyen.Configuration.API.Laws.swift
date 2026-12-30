public import Adyen_Configuration
public import HTTP
public import HTTP_Router

extension Adyen.Configuration.API {
    public enum Laws {}
}

extension Adyen.Configuration.API.Laws {
    public static func reads(_ call: Adyen.Configuration.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Configuration.API.router)
    }
}
