public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPlatformsNotificationContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var createNotificationConfiguration: AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration { get }
            var deleteNotificationConfigurations: AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations { get }
            var getNotificationConfiguration: AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration { get }
            var getNotificationConfigurationList: AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList { get }
            var testNotificationConfiguration: AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration { get }
            var updateNotificationConfiguration: AdyenPlatformsNotificationContracts.API.UpdateNotificationConfiguration { get }
        }
    }
}

extension AdyenPlatformsNotificationContracts.API: HTTP.Interface {}
