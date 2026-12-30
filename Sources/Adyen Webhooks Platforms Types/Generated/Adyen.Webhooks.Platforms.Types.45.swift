import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderDetails: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress
        @Named("bankAccountDetails")
        public var bankAccountDetails: [Adyen.Webhooks.Platforms.BankAccountDetail]?
        @Named("bankAggregatorDataReference")
        public var bankAggregatorDataReference: String?
        @Named("businessDetails")
        public var businessDetails: Adyen.Webhooks.Platforms.BusinessDetails?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("individualDetails")
        public var individualDetails: Adyen.Webhooks.Platforms.IndividualDetails?
        @Named("lastReviewDate")
        public var lastReviewDate: String?
        @Named("legalArrangements")
        public var legalArrangements: [Adyen.Webhooks.Platforms.LegalArrangementDetail]?
        @Named("merchantCategoryCode")
        public var merchantCategoryCode: String?
        public var metadata: [String: String]?
        @Named("payoutMethods")
        public var payoutMethods: [Adyen.Webhooks.Platforms.PayoutMethod]?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber?
        @Named("principalBusinessAddress")
        public var principalBusinessAddress: Adyen.Webhooks.Platforms.ViasAddress?
        @Named("storeDetails")
        public var storeDetails: [Adyen.Webhooks.Platforms.StoreDetail]?
        @Named("webAddress")
        public var webAddress: String?

        @inline(never)
        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress,
            bankAccountDetails: [Adyen.Webhooks.Platforms.BankAccountDetail]? = nil,
            bankAggregatorDataReference: String? = nil,
            businessDetails: Adyen.Webhooks.Platforms.BusinessDetails? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            individualDetails: Adyen.Webhooks.Platforms.IndividualDetails? = nil,
            lastReviewDate: String? = nil,
            legalArrangements: [Adyen.Webhooks.Platforms.LegalArrangementDetail]? = nil,
            merchantCategoryCode: String? = nil,
            metadata: [String: String]? = nil,
            payoutMethods: [Adyen.Webhooks.Platforms.PayoutMethod]? = nil,
            phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber? = nil,
            principalBusinessAddress: Adyen.Webhooks.Platforms.ViasAddress? = nil,
            storeDetails: [Adyen.Webhooks.Platforms.StoreDetail]? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.bankAccountDetails = bankAccountDetails
            self.bankAggregatorDataReference = bankAggregatorDataReference
            self.businessDetails = businessDetails
            self.email = email
            self.fullPhoneNumber = fullPhoneNumber
            self.individualDetails = individualDetails
            self.lastReviewDate = lastReviewDate
            self.legalArrangements = legalArrangements
            self.merchantCategoryCode = merchantCategoryCode
            self.metadata = metadata
            self.payoutMethods = payoutMethods
            self.phoneNumber = phoneNumber
            self.principalBusinessAddress = principalBusinessAddress
            self.storeDetails = storeDetails
            self.webAddress = webAddress
        }
    }
}
