public import Adyen_Transfers
public import HTTP
public import HTTP_Router

extension Adyen.Transfers.API {
    public enum Laws {}
}

extension Adyen.Transfers.API.Laws {
    public static func reads(_ call: Adyen.Transfers.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Transfers.API.router)
    }
}
