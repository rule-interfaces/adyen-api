public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportAvailableNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountType")
        public var accountType: String?
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("remoteAccessUrl")
        public var remoteAccessUrl: String?
        public var success: Bool?

        public init(accountCode: String? = nil, accountType: String? = nil, eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, remoteAccessUrl: String? = nil, success: Bool? = nil) {
            self.accountCode = accountCode
            self.accountType = accountType
            self.eventDate = eventDate
            self.remoteAccessUrl = remoteAccessUrl
            self.success = success
        }
    }
}
