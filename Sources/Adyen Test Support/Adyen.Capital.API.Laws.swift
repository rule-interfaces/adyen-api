public import Adyen_Capital
public import HTTP
public import HTTP_Router

extension Adyen.Capital.API {
    public enum Laws {}
}

extension Adyen.Capital.API.Laws {
    public static func reads(_ call: Adyen.Capital.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Capital.API.router)
    }
}
