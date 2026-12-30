public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Managed.Risk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReserveWaiverRemovedNotificationResource: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?

        public init(
            accountHolderId: String,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.eventDate = eventDate
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
        }
    }
}
