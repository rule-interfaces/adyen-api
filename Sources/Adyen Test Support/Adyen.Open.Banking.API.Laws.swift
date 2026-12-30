public import Adyen_Open_Banking
public import HTTP
public import HTTP_Router

extension Adyen.Open.Banking.API {
    public enum Laws {}
}

extension Adyen.Open.Banking.API.Laws {
    public static func reads(_ call: Adyen.Open.Banking.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Open.Banking.API.router)
    }
}
