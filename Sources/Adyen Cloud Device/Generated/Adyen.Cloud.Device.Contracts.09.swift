public import Adyen_Cloud_Device_Types

extension Adyen.Cloud.Device.Path.Merchant {
    public struct ConnectedDevices: Sendable {
        package let contract: AdyenCloudDeviceContracts.API
        package let merchantAccount: String
    }
}

extension Adyen.Cloud.Device.Path.Merchant {
    public var connectedDevices: Adyen.Cloud.Device.Path.Merchant.ConnectedDevices { .init(contract: contract, merchantAccount: merchantAccount) }
}

extension Adyen.Cloud.Device.Path.Merchant.ConnectedDevices {
    public func list(store: String? = nil) async throws(Adyen.Cloud.Device.Failure) -> Adyen.Cloud.Device.ConnectedDevicesResponse {
        try await self.contract.merchants.connectedDevices.list(merchantAccount: self.merchantAccount, AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.Request.ListQuery(store: store))
    }
}
