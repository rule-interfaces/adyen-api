public import Adyen_Stored_Value
public import HTTP
public import HTTP_Router

extension Adyen.Stored.Value.API {
    public enum Laws {}
}

extension Adyen.Stored.Value.API.Laws {
    public static func reads(_ call: Adyen.Stored.Value.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Stored.Value.API.router)
    }
}
