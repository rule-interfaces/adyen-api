public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device.Path.Merchant.Device {
    public struct Status: Sendable {
        package let contract: AdyenCloudDeviceContracts.API
        package let merchantAccount: String
        package let deviceId: String
    }
}

extension Adyen.Cloud.Device.Path.Merchant.Device {
    public var status: Adyen.Cloud.Device.Path.Merchant.Device.Status { .init(contract: contract, merchantAccount: merchantAccount, deviceId: deviceId) }
}

extension Adyen.Cloud.Device.Path.Merchant.Device.Status {
    public func get() async throws(Adyen.Cloud.Device.Failure) -> Adyen.Cloud.Device.DeviceStatusResponse {
        try await self.contract.merchants.devices.status.get(merchantAccount: self.merchantAccount, deviceId: self.deviceId)
    }
}
