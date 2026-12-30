public import Adyen_Raise_Disputes
public import HTTP
public import HTTP_Router

extension Adyen.Raise.Disputes.API {
    public enum Laws {}
}

extension Adyen.Raise.Disputes.API.Laws {
    public static func reads(_ call: Adyen.Raise.Disputes.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Raise.Disputes.API.router)
    }
}
