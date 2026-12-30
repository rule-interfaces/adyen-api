public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device.Path {
    public struct Merchants: Sendable {
        package let contract: AdyenCloudDeviceContracts.API
    }
}

extension Adyen.Cloud.Device.Path {
    public var merchants: Adyen.Cloud.Device.Path.Merchants { .init(contract: contract) }
}
