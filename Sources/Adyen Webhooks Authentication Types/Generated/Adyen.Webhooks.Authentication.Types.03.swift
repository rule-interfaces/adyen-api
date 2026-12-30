public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelayedAuthenticationRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        public var purchase: Adyen.Webhooks.Authentication.Purchase
        public var environment: String?
        @Named("threeDSRequestorAppURL")
        public var threeDsRequestorAppUrl: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(
            id: String,
            paymentInstrumentId: String,
            purchase: Adyen.Webhooks.Authentication.Purchase,
            environment: String? = nil,
            threeDsRequestorAppUrl: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil
        ) {
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.purchase = purchase
            self.environment = environment
            self.threeDsRequestorAppUrl = threeDsRequestorAppUrl
            self.timestamp = timestamp
            self.type = type
        }
    }
}
