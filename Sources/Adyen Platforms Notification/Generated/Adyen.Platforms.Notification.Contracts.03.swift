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
    public struct GetNotificationConfiguration: GetNotificationConfiguration.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationResponse
        }
    }
}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration: HTTP.Interface {}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Notification/v6/getNotificationConfiguration"
        HTTP.Body.json(AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration {
    public enum RequestValues {}
}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("notificationId")
        public var notificationId: Int64

        public init(notificationId: Int64) {
            self.notificationId = notificationId
        }
    }
}
