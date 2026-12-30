public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Forward {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardApiNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: String
        public var data: Adyen.Webhooks.Forward.ForwardApiNotificationData?
        public var environment: String?
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: String,
            data: Adyen.Webhooks.Forward.ForwardApiNotificationData? = nil,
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
