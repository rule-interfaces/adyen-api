public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForexQuote: Hashable, Sendable, JSON.Coded {
        @Named("basePoints")
        public var basePoints: Int32
        @Named("validTill")
        public var validTill: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var account: String?
        @Named("accountType")
        public var accountType: String?
        @Named("baseAmount")
        public var baseAmount: Adyen.Checkout.Amount?
        public var buy: Adyen.Checkout.Amount?
        public var interbank: Adyen.Checkout.Amount?
        public var reference: String?
        public var sell: Adyen.Checkout.Amount?
        public var signature: String?
        public var source: String?
        public var type: String?

        public init(
            basePoints: Int32,
            validTill: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            account: String? = nil,
            accountType: String? = nil,
            baseAmount: Adyen.Checkout.Amount? = nil,
            buy: Adyen.Checkout.Amount? = nil,
            interbank: Adyen.Checkout.Amount? = nil,
            reference: String? = nil,
            sell: Adyen.Checkout.Amount? = nil,
            signature: String? = nil,
            source: String? = nil,
            type: String? = nil
        ) {
            self.basePoints = basePoints
            self.validTill = validTill
            self.account = account
            self.accountType = accountType
            self.baseAmount = baseAmount
            self.buy = buy
            self.interbank = interbank
            self.reference = reference
            self.sell = sell
            self.signature = signature
            self.source = source
            self.type = type
        }
    }
}
