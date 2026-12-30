public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTopUpMandate: Hashable, Sendable, JSON.Coded {
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reference: String?

        public init(creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, reference: String? = nil) {
            self.creationDate = creationDate
            self.reference = reference
        }
    }
}
