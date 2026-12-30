public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification {
    public struct Path: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API

        public init(_ api: AdyenPlatformsNotificationContracts.API) { contract = api }
    }
}
