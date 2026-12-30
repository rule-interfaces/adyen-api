public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification.Path {
    public struct TestNotificationConfiguration: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API
    }
}

extension Adyen.Platforms.Notification.Path {
    public var testNotificationConfiguration: Adyen.Platforms.Notification.Path.TestNotificationConfiguration { .init(contract: contract) }
}

extension Adyen.Platforms.Notification.Path.TestNotificationConfiguration {
    public func callAsFunction(
        notificationId: Int64,
        eventTypes: [AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction.EventTypes]? = nil
    ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.TestNotificationConfigurationResponse {
        try await self.contract.testNotificationConfiguration(
            AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction(notificationId: notificationId, eventTypes: eventTypes)
        )
    }
}
