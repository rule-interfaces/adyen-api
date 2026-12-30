public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device {
    public struct Path: Sendable {
        package let contract: AdyenCloudDeviceContracts.API

        public init(_ api: AdyenCloudDeviceContracts.API) { contract = api }
    }
}
