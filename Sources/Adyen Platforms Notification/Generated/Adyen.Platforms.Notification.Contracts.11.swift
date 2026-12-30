public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification.Path {
    public struct GetNotificationConfiguration: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API
    }
}

extension Adyen.Platforms.Notification.Path {
    public var getNotificationConfiguration: Adyen.Platforms.Notification.Path.GetNotificationConfiguration { .init(contract: contract) }
}

extension Adyen.Platforms.Notification.Path.GetNotificationConfiguration {
    public func callAsFunction(notificationId: Int64) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationResponse {
        try await self.contract.getNotificationConfiguration(AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.RequestValues.CallAsFunction(notificationId: notificationId))
    }
}
