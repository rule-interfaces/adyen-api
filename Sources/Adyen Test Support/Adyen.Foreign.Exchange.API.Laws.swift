public import Adyen_Foreign_Exchange
public import HTTP
public import HTTP_Router

extension Adyen.Foreign.Exchange.API {
    public enum Laws {}
}

extension Adyen.Foreign.Exchange.API.Laws {
    public static func reads(_ call: Adyen.Foreign.Exchange.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Foreign.Exchange.API.router)
    }
}
