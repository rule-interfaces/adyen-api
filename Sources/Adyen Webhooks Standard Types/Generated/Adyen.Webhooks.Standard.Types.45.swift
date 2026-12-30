import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoRescueNotificationRequestItemWrapper: Hashable, Sendable, JSON.Coded {
        @Named("NotificationRequestItem")
        public var notificationRequestItem: Adyen.Webhooks.Standard.AutoRescueNotificationRequestItem?

        public init(notificationRequestItem: Adyen.Webhooks.Standard.AutoRescueNotificationRequestItem? = nil) {
            self.notificationRequestItem = notificationRequestItem
        }
    }
}
