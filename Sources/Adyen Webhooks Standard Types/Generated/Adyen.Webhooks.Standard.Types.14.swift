import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpireNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var live: String?
        @Named("notificationItems")
        public var notificationItems: [Adyen.Webhooks.Standard.ExpireNotificationRequestItemWrapper]?

        public init(live: String? = nil, notificationItems: [Adyen.Webhooks.Standard.ExpireNotificationRequestItemWrapper]? = nil) {
            self.live = live
            self.notificationItems = notificationItems
        }
    }
}
