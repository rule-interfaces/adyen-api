public import Adyen_Payout
public import HTTP
public import HTTP_Router

extension Adyen.Payout.API {
    public enum Laws {}
}

extension Adyen.Payout.API.Laws {
    public static func reads(_ call: Adyen.Payout.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Payout.API.router)
    }
}
