public import Adyen_POS_Mobile
public import HTTP
public import HTTP_Router

extension Adyen.POS.Mobile.API {
    public enum Laws {}
}

extension Adyen.POS.Mobile.API.Laws {
    public static func reads(_ call: Adyen.POS.Mobile.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.POS.Mobile.API.router)
    }
}
