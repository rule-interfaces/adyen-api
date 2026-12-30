public import Adyen_Cloud_Device
public import HTTP
public import HTTP_Router

extension Adyen.Cloud.Device.API {
    public enum Laws {}
}

extension Adyen.Cloud.Device.API.Laws {
    public static func reads(_ call: Adyen.Cloud.Device.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Cloud.Device.API.router)
    }
}
