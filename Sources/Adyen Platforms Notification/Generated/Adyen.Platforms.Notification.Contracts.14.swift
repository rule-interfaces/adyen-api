public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification.Path {
    public struct UpdateNotificationConfiguration: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API
    }
}

extension Adyen.Platforms.Notification.Path {
    public var updateNotificationConfiguration: Adyen.Platforms.Notification.Path.UpdateNotificationConfiguration { .init(contract: contract) }
}

extension Adyen.Platforms.Notification.Path.UpdateNotificationConfiguration {
    public func callAsFunction(
        configurationDetails: Adyen.Platforms.Notification.NotificationConfigurationDetails
    ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationResponse {
        try await self.contract.updateNotificationConfiguration(
            AdyenPlatformsNotificationContracts.API.UpdateNotificationConfiguration.RequestValues.CallAsFunction(configurationDetails: configurationDetails)
        )
    }
}
