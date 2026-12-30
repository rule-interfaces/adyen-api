public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenCloudDeviceContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var merchants: AdyenCloudDeviceContracts.API.Merchants { get }
        }
    }
}

extension AdyenCloudDeviceContracts.API: HTTP.Interface {}
