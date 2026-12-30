public import Adyen_Test_Cards
public import HTTP
public import HTTP_Router

extension Adyen.Test.Cards.API {
    public enum Laws {}
}

extension Adyen.Test.Cards.API.Laws {
    public static func reads(_ call: Adyen.Test.Cards.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Test.Cards.API.router)
    }
}
