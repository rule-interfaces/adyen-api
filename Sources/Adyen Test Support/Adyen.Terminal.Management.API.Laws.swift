public import Adyen_Terminal_Management
public import HTTP
public import HTTP_Router

extension Adyen.Terminal.Management.API {
    public enum Laws {}
}

extension Adyen.Terminal.Management.API.Laws {
    public static func reads(_ call: Adyen.Terminal.Management.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Terminal.Management.API.router)
    }
}
