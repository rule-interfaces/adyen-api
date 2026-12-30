public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchase: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("merchantName")
        public var merchantName: String
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Authentication.Amount

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, merchantName: String, originalAmount: Adyen.Webhooks.Authentication.Amount) {
            self.date = date
            self.merchantName = merchantName
            self.originalAmount = originalAmount
        }
    }
}
