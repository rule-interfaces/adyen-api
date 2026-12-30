public import Adyen_Document_Collector
public import HTTP
public import HTTP_Router

extension Adyen.Document.Collector.API {
    public enum Laws {}
}

extension Adyen.Document.Collector.API.Laws {
    public static func reads(_ call: Adyen.Document.Collector.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Document.Collector.API.router)
    }
}
