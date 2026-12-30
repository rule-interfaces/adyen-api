public import Adyen_Management
public import HTTP
public import HTTP_Router

extension Adyen.Management.API {
    public enum Laws {}
}

extension Adyen.Management.API.Laws {
    public static func reads(_ call: Adyen.Management.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Management.API.router)
    }
}
