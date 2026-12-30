public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchNotificationOfChangeNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: String
        public var data: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestData?
        public var environment: String?
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: String,
            data: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestData? = nil,
            environment: String? = nil,
            version: String? = nil
        ) {
            self.createdAt = createdAt
            self.type = type
            self.data = data
            self.environment = environment
            self.version = version
        }
    }
}
