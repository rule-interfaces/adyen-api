public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification.Path {
    public struct DeleteNotificationConfigurations: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API
    }
}

extension Adyen.Platforms.Notification.Path {
    public var deleteNotificationConfigurations: Adyen.Platforms.Notification.Path.DeleteNotificationConfigurations { .init(contract: contract) }
}

extension Adyen.Platforms.Notification.Path.DeleteNotificationConfigurations {
    public func callAsFunction(notificationIds: [Int64]) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GenericResponse {
        try await self.contract.deleteNotificationConfigurations(
            AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.RequestValues.CallAsFunction(notificationIds: notificationIds)
        )
    }
}
