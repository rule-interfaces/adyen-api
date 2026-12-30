import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationResponse: Hashable, Sendable, JSON.Coded {
        @Named("notificationResponse")
        public var notificationResponse: String?

        public init(notificationResponse: String? = nil) {
            self.notificationResponse = notificationResponse
        }
    }
}
