public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device.Path.Merchant {
    public struct Device: Sendable {
        package let contract: AdyenCloudDeviceContracts.API
        package let merchantAccount: String
        package let deviceId: String
    }
}

extension Adyen.Cloud.Device.Path.Merchant {
    public func device(_ deviceId: String) -> Adyen.Cloud.Device.Path.Merchant.Device { .init(contract: contract, merchantAccount: merchantAccount, deviceId: deviceId) }
}

extension Adyen.Cloud.Device.Path.Merchant.Device {
    public func async(saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>) async throws(Adyen.Cloud.Device.Failure) -> String {
        try await self.contract.merchants.devices.async(
            merchantAccount: self.merchantAccount,
            deviceId: self.deviceId,
            AdyenCloudDeviceContracts.API.Merchants.Devices.Request.Async(saleToPoiRequest: saleToPoiRequest)
        )
    }

    public func sync(saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>) async throws(Adyen.Cloud.Device.Failure) -> Adyen.Cloud.Device.TerminalAPIResponse {
        try await self.contract.merchants.devices.sync(
            merchantAccount: self.merchantAccount,
            deviceId: self.deviceId,
            AdyenCloudDeviceContracts.API.Merchants.Devices.Request.Sync(saleToPoiRequest: saleToPoiRequest)
        )
    }
}
