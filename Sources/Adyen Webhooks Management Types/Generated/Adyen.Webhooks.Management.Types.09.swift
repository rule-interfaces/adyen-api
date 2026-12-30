import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalAssignmentNotificationResponse: Hashable, Sendable, JSON.Coded {
        @Named("notificationResponse")
        public var notificationResponse: String?

        public init(notificationResponse: String? = nil) {
            self.notificationResponse = notificationResponse
        }
    }
}
