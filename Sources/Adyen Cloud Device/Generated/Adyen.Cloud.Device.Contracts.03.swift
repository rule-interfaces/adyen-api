public import Adyen_Cloud_Device_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenCloudDeviceContracts.API.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var status: AdyenCloudDeviceContracts.API.Merchants.Devices.Status { get }
            func async(merchantAccount: String, deviceId: String, _ request: AdyenCloudDeviceContracts.API.Merchants.Devices.Request.Async) async throws(Adyen.Cloud.Device.Failure) -> String
            func sync(
                merchantAccount: String,
                deviceId: String,
                _ request: AdyenCloudDeviceContracts.API.Merchants.Devices.Request.Sync
            ) async throws(Adyen.Cloud.Device.Failure) -> Adyen.Cloud.Device.TerminalAPIResponse
        }
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.Devices: HTTP.Interface {}

extension AdyenCloudDeviceContracts.API.Merchants.Devices.Async: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/merchants"
        \.merchantAccount
        "devices"
        \.deviceId
        "async"
        HTTP.Body.json(AdyenCloudDeviceContracts.API.Merchants.Devices.Request.Async.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Adyen.Cloud.Device.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Adyen.Cloud.Device.Failure.refusal)
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.Devices.Sync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/merchants"
        \.merchantAccount
        "devices"
        \.deviceId
        "sync"
        HTTP.Body.json(AdyenCloudDeviceContracts.API.Merchants.Devices.Request.Sync.self)
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.Devices {
    public enum Request {}
}

extension AdyenCloudDeviceContracts.API.Merchants.Devices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Async: Hashable, Sendable, JSON.Coded {
        @Named("SaleToPOIRequest")
        public var saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>

        public init(saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>) {
            self.saleToPoiRequest = saleToPoiRequest
        }
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.Devices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sync: Hashable, Sendable, JSON.Coded {
        @Named("SaleToPOIRequest")
        public var saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>

        public init(saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>) {
            self.saleToPoiRequest = saleToPoiRequest
        }
    }
}
