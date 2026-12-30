public import Adyen_Data_Protection
public import HTTP
public import HTTP_Router

extension Adyen.Data.Protection.API {
    public enum Laws {}
}

extension Adyen.Data.Protection.API.Laws {
    public static func reads(_ call: Adyen.Data.Protection.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Data.Protection.API.router)
    }
}
