public import Adyen_Platforms_Account_Types

extension Adyen.Platforms.Account {
    public struct Path: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API

        public init(_ api: AdyenPlatformsAccountContracts.API) { contract = api }
    }
}
