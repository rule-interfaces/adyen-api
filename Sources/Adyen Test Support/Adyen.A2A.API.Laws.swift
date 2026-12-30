public import Adyen_A2A
public import HTTP
public import HTTP_Router

extension Adyen.A2A.API {
    public enum Laws {}
}

extension Adyen.A2A.API.Laws {
    public static func reads(_ call: Adyen.A2A.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.A2A.API.router)
    }
}
