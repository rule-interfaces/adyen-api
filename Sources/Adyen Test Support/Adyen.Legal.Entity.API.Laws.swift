public import Adyen_Legal_Entity
public import HTTP
public import HTTP_Router

extension Adyen.Legal.Entity.API {
    public enum Laws {}
}

extension Adyen.Legal.Entity.API.Laws {
    public static func reads(_ call: Adyen.Legal.Entity.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Legal.Entity.API.router)
    }
}
