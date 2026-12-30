public import Adyen_Payment
public import HTTP
public import HTTP_Router

extension Adyen.Payment.API {
    public enum Laws {}
}

extension Adyen.Payment.API.Laws {
    public static func reads(_ call: Adyen.Payment.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Payment.API.router)
    }
}
