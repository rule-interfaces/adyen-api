public import Adyen_Soft_POS
public import HTTP
public import HTTP_Router

extension Adyen.Soft.POS.API {
    public enum Laws {}
}

extension Adyen.Soft.POS.API.Laws {
    public static func reads(_ call: Adyen.Soft.POS.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Soft.POS.API.router)
    }
}
