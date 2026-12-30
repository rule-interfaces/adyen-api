public import Adyen_Balance_Control
public import HTTP
public import HTTP_Router

extension Adyen.Balance.Control.API {
    public enum Laws {}
}

extension Adyen.Balance.Control.API.Laws {
    public static func reads(_ call: Adyen.Balance.Control.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Balance.Control.API.router)
    }
}
