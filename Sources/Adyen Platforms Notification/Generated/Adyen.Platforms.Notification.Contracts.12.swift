public import Adyen_Platforms_Notification_Types

extension Adyen.Platforms.Notification.Path {
    public struct GetNotificationConfigurationList: Sendable {
        package let contract: AdyenPlatformsNotificationContracts.API
    }
}

extension Adyen.Platforms.Notification.Path {
    public var getNotificationConfigurationList: Adyen.Platforms.Notification.Path.GetNotificationConfigurationList { .init(contract: contract) }
}

extension Adyen.Platforms.Notification.Path.GetNotificationConfigurationList {
    public func callAsFunction() async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationListResponse {
        try await self.contract.getNotificationConfigurationList(AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.RequestValues.CallAsFunction())
    }
}
