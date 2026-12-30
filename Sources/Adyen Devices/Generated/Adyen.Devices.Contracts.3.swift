public import Adyen_Devices_Types

extension Adyen.Devices {
    public struct Path: Sendable {
        package let contract: AdyenDevicesContracts.API

        public init(_ api: AdyenDevicesContracts.API) { contract = api }
    }
}
