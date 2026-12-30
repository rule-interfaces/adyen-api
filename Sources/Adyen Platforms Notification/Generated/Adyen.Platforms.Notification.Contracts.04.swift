public import Adyen_Platforms_Notification_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsNotificationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetNotificationConfigurationList: GetNotificationConfigurationList.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.GetNotificationConfigurationListResponse
        }
    }
}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList: HTTP.Interface {}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Notification/v6/getNotificationConfigurationList"
        HTTP.Body.json(AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList {
    public enum RequestValues {}
}

extension AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}
