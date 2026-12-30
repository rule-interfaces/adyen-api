public import Adyen_Platforms_Notification
public import HTTP
public import HTTP_Router

extension Adyen.Platforms.Notification.API {
    public enum Laws {}
}

extension Adyen.Platforms.Notification.API.Laws {
    public static func reads(_ call: Adyen.Platforms.Notification.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Platforms.Notification.API.router)
    }
}
