public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device.Path.Merchant {
    public struct Devices: Sendable {
        package let contract: AdyenCloudDeviceContracts.API
        package let merchantAccount: String
    }
}

extension Adyen.Cloud.Device.Path.Merchant {
    public var devices: Adyen.Cloud.Device.Path.Merchant.Devices { .init(contract: contract, merchantAccount: merchantAccount) }
}
