import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNotificationConfigurationListResponse: Hashable, Sendable, JSON.Coded {
        public var configurations: [Adyen.Platforms.Notification.NotificationConfigurationDetails]?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Notification.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            configurations: [Adyen.Platforms.Notification.NotificationConfigurationDetails]? = nil,
            invalidFields: [Adyen.Platforms.Notification.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.configurations = configurations
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}
