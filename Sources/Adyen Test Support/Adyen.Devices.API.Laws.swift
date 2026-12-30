public import Adyen_Devices
public import HTTP
public import HTTP_Router

extension Adyen.Devices.API {
    public enum Laws {}
}

extension Adyen.Devices.API.Laws {
    public static func reads(_ call: Adyen.Devices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Adyen.Devices.API.router)
    }
}
