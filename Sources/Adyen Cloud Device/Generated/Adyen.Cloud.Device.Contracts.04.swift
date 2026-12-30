public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenCloudDeviceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchants: Merchants.Interface, Sendable {
        public protocol Interface {
            var connectedDevices: AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices { get }
            var devices: AdyenCloudDeviceContracts.API.Merchants.Devices { get }
        }
    }
}

extension AdyenCloudDeviceContracts.API.Merchants: HTTP.Interface {}
