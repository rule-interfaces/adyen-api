public import Adyen_Data_Protection_Types

extension Adyen.Data.Protection {
    public struct Path: Sendable {
        package let contract: AdyenDataProtectionContracts.API

        public init(_ api: AdyenDataProtectionContracts.API) { contract = api }
    }
}
