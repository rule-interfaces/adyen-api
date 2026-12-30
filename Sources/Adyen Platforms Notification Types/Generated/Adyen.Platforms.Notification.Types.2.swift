import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNotificationConfigurationResponse: Hashable, Sendable, JSON.Coded {
        @Named("configurationDetails")
        public var configurationDetails: Adyen.Platforms.Notification.NotificationConfigurationDetails
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Notification.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            configurationDetails: Adyen.Platforms.Notification.NotificationConfigurationDetails,
            invalidFields: [Adyen.Platforms.Notification.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.configurationDetails = configurationDetails
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}
