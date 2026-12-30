public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredPaymentMethodResource: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        @Named("aliasType")
        public var aliasType: String?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.Address?
        public var brand: String?
        @Named("cardBin")
        public var cardBin: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("externalResponseCode")
        public var externalResponseCode: String?
        @Named("externalTokenReference")
        public var externalTokenReference: String?
        @Named("firstPspReference")
        public var firstPspReference: String?
        @Named("holderName")
        public var holderName: String?
        public var iban: String?
        public var id: String?
        @Named("issuerName")
        public var issuerName: String?
        @Named("lastFour")
        public var lastFour: String?
        public var mandate: Adyen.Checkout.TokenMandate?
        public var name: String?
        @Named("networkTxReference")
        public var networkTxReference: String?
        public var opi: Adyen.Checkout.OpiResponse?
        @Named("ownerName")
        public var ownerName: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("supportedRecurringProcessingModels")
        public var supportedRecurringProcessingModels: [String]?
        @Named("transactionLinkId")
        public var transactionLinkId: String?
        public var type: String?

        @inline(never)
        public init(
            alias: String? = nil,
            aliasType: String? = nil,
            billingAddress: Adyen.Checkout.Address? = nil,
            brand: String? = nil,
            cardBin: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            externalResponseCode: String? = nil,
            externalTokenReference: String? = nil,
            firstPspReference: String? = nil,
            holderName: String? = nil,
            iban: String? = nil,
            id: String? = nil,
            issuerName: String? = nil,
            lastFour: String? = nil,
            mandate: Adyen.Checkout.TokenMandate? = nil,
            name: String? = nil,
            networkTxReference: String? = nil,
            opi: Adyen.Checkout.OpiResponse? = nil,
            ownerName: String? = nil,
            shopperEmail: String? = nil,
            shopperReference: String? = nil,
            supportedRecurringProcessingModels: [String]? = nil,
            transactionLinkId: String? = nil,
            type: String? = nil
        ) {
            self.alias = alias
            self.aliasType = aliasType
            self.billingAddress = billingAddress
            self.brand = brand
            self.cardBin = cardBin
            self.createdAt = createdAt
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.externalResponseCode = externalResponseCode
            self.externalTokenReference = externalTokenReference
            self.firstPspReference = firstPspReference
            self.holderName = holderName
            self.iban = iban
            self.id = id
            self.issuerName = issuerName
            self.lastFour = lastFour
            self.mandate = mandate
            self.name = name
            self.networkTxReference = networkTxReference
            self.opi = opi
            self.ownerName = ownerName
            self.shopperEmail = shopperEmail
            self.shopperReference = shopperReference
            self.supportedRecurringProcessingModels = supportedRecurringProcessingModels
            self.transactionLinkId = transactionLinkId
            self.type = type
        }
    }
}
