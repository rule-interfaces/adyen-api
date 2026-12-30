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
    public struct DeleteNotificationConfigurations: DeleteNotificationConfigurations.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GenericResponse
        }
    }
}

extension AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations: HTTP.Interface {}

extension AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Notification/v6/deleteNotificationConfigurations"
        HTTP.Body.json(AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations {
    public enum RequestValues {}
}

extension AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("notificationIds")
        public var notificationIds: [Int64]

        public init(notificationIds: [Int64]) {
            self.notificationIds = notificationIds
        }
    }
}
