public import Adyen_Platforms_Notification_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsNotificationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateNotificationConfiguration: CreateNotificationConfiguration.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationResponse
        }
    }
}

extension AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration: HTTP.Interface {}

extension AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Notification/v6/createNotificationConfiguration"
        HTTP.Body.json(AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration {
    public enum RequestValues {}
}

extension AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("configurationDetails")
        public var configurationDetails: Adyen.Platforms.Notification.NotificationConfigurationDetails

        public init(configurationDetails: Adyen.Platforms.Notification.NotificationConfigurationDetails) {
            self.configurationDetails = configurationDetails
        }
    }
}
