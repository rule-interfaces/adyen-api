import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReversalNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var live: String?
        @Named("notificationItems")
        public var notificationItems: [Adyen.Webhooks.Standard.ReversalNotificationRequestItemWrapper]?

        public init(live: String? = nil, notificationItems: [Adyen.Webhooks.Standard.ReversalNotificationRequestItemWrapper]? = nil) {
            self.live = live
            self.notificationItems = notificationItems
        }
    }
}
