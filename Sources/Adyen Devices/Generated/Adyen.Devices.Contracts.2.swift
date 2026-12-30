public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenDevicesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var devices: AdyenDevicesContracts.API.Devices { get }
        }
    }
}

extension AdyenDevicesContracts.API: HTTP.Interface {}
