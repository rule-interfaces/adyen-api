public import Adyen_Recurring
public import HTTP
public import HTTP_Router

extension Adyen.Recurring.API {
    public enum Laws {}
}

extension Adyen.Recurring.API.Laws {
    public static func reads(_ call: Adyen.Recurring.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Recurring.API.router)
    }
}
