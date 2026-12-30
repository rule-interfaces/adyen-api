public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderStatusChangeNotification: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var live: Bool
        @Named("pspReference")
        public var pspReference: String
        public var content: Adyen.Webhooks.Platforms.AccountHolderStatusChangeNotificationContent?
        public var error: Adyen.Webhooks.Platforms.NotificationErrorContainer?
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executingUserKey")
        public var executingUserKey: String?

        @inline(never)
        public init(
            eventType: String,
            live: Bool,
            pspReference: String,
            content: Adyen.Webhooks.Platforms.AccountHolderStatusChangeNotificationContent? = nil,
            error: Adyen.Webhooks.Platforms.NotificationErrorContainer? = nil,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executingUserKey: String? = nil
        ) {
            self.eventType = eventType
            self.live = live
            self.pspReference = pspReference
            self.content = content
            self.error = error
            self.eventDate = eventDate
            self.executingUserKey = executingUserKey
        }
    }
}
