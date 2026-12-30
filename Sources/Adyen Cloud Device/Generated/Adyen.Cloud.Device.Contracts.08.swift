public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device.Path {
    public struct Merchant: Sendable {
        package let contract: AdyenCloudDeviceContracts.API
        package let merchantAccount: String
    }
}

extension Adyen.Cloud.Device.Path {
    public func merchant(_ merchantAccount: String) -> Adyen.Cloud.Device.Path.Merchant { .init(contract: contract, merchantAccount: merchantAccount) }
}
