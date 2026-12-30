public import Adyen_Bin_Lookup
public import HTTP
public import HTTP_Router

extension Adyen.Bin.Lookup.API {
    public enum Laws {}
}

extension Adyen.Bin.Lookup.API.Laws {
    public static func reads(_ call: Adyen.Bin.Lookup.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Bin.Lookup.API.router)
    }
}
