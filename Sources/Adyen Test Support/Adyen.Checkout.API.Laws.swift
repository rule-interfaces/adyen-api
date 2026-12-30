public import Adyen_Checkout
public import HTTP
public import HTTP_Router

extension Adyen.Checkout.API {
    public enum Laws {}
}

extension Adyen.Checkout.API.Laws {
    public static func reads(_ call: Adyen.Checkout.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Checkout.API.router)
    }
}
