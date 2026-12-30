public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringDetail: Hashable, Sendable, JSON.Coded {
        @Named("recurringDetailReference")
        public var recurringDetailReference: String
        public var variant: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var alias: String?
        @Named("aliasType")
        public var aliasType: String?
        public var bank: Adyen.Recurring.BankAccount?
        @Named("billingAddress")
        public var billingAddress: Adyen.Recurring.Address?
        public var card: Adyen.Recurring.Card?
        @Named("contractTypes")
        public var contractTypes: [String]?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("firstPspReference")
        public var firstPspReference: String?
        public var name: String?
        @Named("networkTxReference")
        public var networkTxReference: String?
        @Named("paymentMethodVariant")
        public var paymentMethodVariant: String?
        @Named("shopperName")
        public var shopperName: Adyen.Recurring.Name?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        @Named("tokenDetails")
        public var tokenDetails: Adyen.Recurring.TokenDetails?
        @Named("transactionLinkId")
        public var transactionLinkId: String?

        @inline(never)
        public init(
            recurringDetailReference: String,
            variant: String,
            additionalData: [String: String]? = nil,
            alias: String? = nil,
            aliasType: String? = nil,
            bank: Adyen.Recurring.BankAccount? = nil,
            billingAddress: Adyen.Recurring.Address? = nil,
            card: Adyen.Recurring.Card? = nil,
            contractTypes: [String]? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            firstPspReference: String? = nil,
            name: String? = nil,
            networkTxReference: String? = nil,
            paymentMethodVariant: String? = nil,
            shopperName: Adyen.Recurring.Name? = nil,
            socialSecurityNumber: String? = nil,
            tokenDetails: Adyen.Recurring.TokenDetails? = nil,
            transactionLinkId: String? = nil
        ) {
            self.recurringDetailReference = recurringDetailReference
            self.variant = variant
            self.additionalData = additionalData
            self.alias = alias
            self.aliasType = aliasType
            self.bank = bank
            self.billingAddress = billingAddress
            self.card = card
            self.contractTypes = contractTypes
            self.creationDate = creationDate
            self.firstPspReference = firstPspReference
            self.name = name
            self.networkTxReference = networkTxReference
            self.paymentMethodVariant = paymentMethodVariant
            self.shopperName = shopperName
            self.socialSecurityNumber = socialSecurityNumber
            self.tokenDetails = tokenDetails
            self.transactionLinkId = transactionLinkId
        }
    }
}
