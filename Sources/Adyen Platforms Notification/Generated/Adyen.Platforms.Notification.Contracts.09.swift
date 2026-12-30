public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification.Path {
    public struct CreateNotificationConfiguration: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API
    }
}

extension Adyen.Platforms.Notification.Path {
    public var createNotificationConfiguration: Adyen.Platforms.Notification.Path.CreateNotificationConfiguration { .init(contract: contract) }
}

extension Adyen.Platforms.Notification.Path.CreateNotificationConfiguration {
    public func callAsFunction(
        configurationDetails: Adyen.Platforms.Notification.NotificationConfigurationDetails
    ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationResponse {
        try await self.contract.createNotificationConfiguration(
            AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.RequestValues.CallAsFunction(configurationDetails: configurationDetails)
        )
    }
}
