import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderDetails: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Platforms.Account.ViasAddress?
        @Named("bankAccountDetails")
        public var bankAccountDetails: [Adyen.Platforms.Account.BankAccountDetail]?
        @Named("bankAggregatorDataReference")
        public var bankAggregatorDataReference: String?
        @Named("businessDetails")
        public var businessDetails: Adyen.Platforms.Account.BusinessDetails?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("individualDetails")
        public var individualDetails: Adyen.Platforms.Account.IndividualDetails?
        @Named("lastReviewDate")
        public var lastReviewDate: String?
        @Named("legalArrangements")
        public var legalArrangements: [Adyen.Platforms.Account.LegalArrangementDetail]?
        @Named("merchantCategoryCode")
        public var merchantCategoryCode: String?
        public var metadata: [String: String]?
        @Named("payoutMethods")
        public var payoutMethods: [Adyen.Platforms.Account.PayoutMethod]?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber?
        @Named("principalBusinessAddress")
        public var principalBusinessAddress: Adyen.Platforms.Account.ViasAddress?
        @Named("storeDetails")
        public var storeDetails: [Adyen.Platforms.Account.StoreDetail]?
        @Named("webAddress")
        public var webAddress: String?

        @inline(never)
        public init(
            address: Adyen.Platforms.Account.ViasAddress? = nil,
            bankAccountDetails: [Adyen.Platforms.Account.BankAccountDetail]? = nil,
            bankAggregatorDataReference: String? = nil,
            businessDetails: Adyen.Platforms.Account.BusinessDetails? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            individualDetails: Adyen.Platforms.Account.IndividualDetails? = nil,
            lastReviewDate: String? = nil,
            legalArrangements: [Adyen.Platforms.Account.LegalArrangementDetail]? = nil,
            merchantCategoryCode: String? = nil,
            metadata: [String: String]? = nil,
            payoutMethods: [Adyen.Platforms.Account.PayoutMethod]? = nil,
            phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber? = nil,
            principalBusinessAddress: Adyen.Platforms.Account.ViasAddress? = nil,
            storeDetails: [Adyen.Platforms.Account.StoreDetail]? = nil,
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
