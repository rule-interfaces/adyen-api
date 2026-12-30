public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Forward {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardApiNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("eventDateTime")
        public var eventDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("externalPsp")
        public var externalPsp: String
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("merchantCountryCode")
        public var merchantCountryCode: String
        @Named("merchantReference")
        public var merchantReference: String
        @Named("pspReference")
        public var pspReference: String
        public var scheme: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String
        @Named("amountCurrency")
        public var amountCurrency: String?
        @Named("amountValue")
        public var amountValue: Int64?
        @Named("externalNetworkTxReferenceFound")
        public var externalNetworkTxReferenceFound: Bool?
        @Named("externalNetworkTxReferenceRequested")
        public var externalNetworkTxReferenceRequested: Bool?
        @Named("externalPartyResponseBody")
        public var externalPartyResponseBody: String?
        @Named("externalPspTransactionStatus")
        public var externalPspTransactionStatus: String?
        @Named("externalTransactionLinkIdFound")
        public var externalTransactionLinkIdFound: Bool?
        @Named("externalTransactionLinkIdRequested")
        public var externalTransactionLinkIdRequested: Bool?

        public init(
            eventDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalPsp: String,
            merchantAccountCode: String,
            merchantCountryCode: String,
            merchantReference: String,
            pspReference: String,
            scheme: String,
            shopperReference: String,
            storedPaymentMethodId: String,
            amountCurrency: String? = nil,
            amountValue: Int64? = nil,
            externalNetworkTxReferenceFound: Bool? = nil,
            externalNetworkTxReferenceRequested: Bool? = nil,
            externalPartyResponseBody: String? = nil,
            externalPspTransactionStatus: String? = nil,
            externalTransactionLinkIdFound: Bool? = nil,
            externalTransactionLinkIdRequested: Bool? = nil
        ) {
            self.eventDateTime = eventDateTime
            self.externalPsp = externalPsp
            self.merchantAccountCode = merchantAccountCode
            self.merchantCountryCode = merchantCountryCode
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.scheme = scheme
            self.shopperReference = shopperReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.amountCurrency = amountCurrency
            self.amountValue = amountValue
            self.externalNetworkTxReferenceFound = externalNetworkTxReferenceFound
            self.externalNetworkTxReferenceRequested = externalNetworkTxReferenceRequested
            self.externalPartyResponseBody = externalPartyResponseBody
            self.externalPspTransactionStatus = externalPspTransactionStatus
            self.externalTransactionLinkIdFound = externalTransactionLinkIdFound
            self.externalTransactionLinkIdRequested = externalTransactionLinkIdRequested
        }
    }
}
