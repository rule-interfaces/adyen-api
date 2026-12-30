public import Adyen_Devices_Types

extension Adyen.Devices.Path {
    public struct Devices: Sendable {
        package let contract: AdyenDevicesContracts.API
    }
}

extension Adyen.Devices.Path {
    public var devices: Adyen.Devices.Path.Devices { .init(contract: contract) }
}

extension Adyen.Devices.Path.Devices {
    public func list(
        merchantIds: String? = nil,
        storeIds: String? = nil,
        type: AdyenDevicesContracts.API.Devices.Request.ListQuery.TypeValue? = nil,
        cursor: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Adyen.Devices.Failure) -> Adyen.Devices.ListDevicesResponse {
        try await self.contract.devices.list(AdyenDevicesContracts.API.Devices.Request.ListQuery(merchantIds: merchantIds, storeIds: storeIds, type: type, cursor: cursor, pageSize: pageSize))
    }
}
