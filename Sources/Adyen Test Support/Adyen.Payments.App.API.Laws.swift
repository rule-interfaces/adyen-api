public import Adyen_Payments_App
public import HTTP
public import HTTP_Router

extension Adyen.Payments.App.API {
    public enum Laws {}
}

extension Adyen.Payments.App.API.Laws {
    public static func reads(_ call: Adyen.Payments.App.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Payments.App.API.router)
    }
}
