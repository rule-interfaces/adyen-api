public import Adyen_Cloud_Device_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenCloudDeviceContracts.API.Merchants.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(merchantAccount: String, deviceId: String) async throws(Adyen.Cloud.Device.Failure) -> Adyen.Cloud.Device.DeviceStatusResponse
        }
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.Devices.Status: HTTP.Interface {}

extension AdyenCloudDeviceContracts.API.Merchants.Devices.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/merchants"
        \.merchantAccount
        "devices"
        \.deviceId
        "status"
    }
}
