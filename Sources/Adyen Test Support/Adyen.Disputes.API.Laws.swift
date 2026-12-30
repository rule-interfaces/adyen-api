public import Adyen_Disputes
public import HTTP
public import HTTP_Router

extension Adyen.Disputes.API {
    public enum Laws {}
}

extension Adyen.Disputes.API.Laws {
    public static func reads(_ call: Adyen.Disputes.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Disputes.API.router)
    }
}
