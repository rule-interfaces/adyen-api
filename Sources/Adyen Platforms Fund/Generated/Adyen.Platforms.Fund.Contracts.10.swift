public import Adyen_Platforms_Fund_Types

extension Adyen.Platforms.Fund {
    public struct Path: Sendable {
        package let contract: AdyenPlatformsFundContracts.API

        public init(_ api: AdyenPlatformsFundContracts.API) { contract = api }
    }
}
