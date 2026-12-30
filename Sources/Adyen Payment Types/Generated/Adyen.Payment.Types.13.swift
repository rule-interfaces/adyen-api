import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundDestination: Hashable, Sendable, JSON.Coded {
        @Named("IBAN")
        public var iban: String?
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("billingAddress")
        public var billingAddress: Adyen.Payment.Address?
        public var card: Adyen.Payment.Card?
        @Named("selectedRecurringDetailReference")
        public var selectedRecurringDetailReference: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperName")
        public var shopperName: Adyen.Payment.Name?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("subMerchant")
        public var subMerchant: Adyen.Payment.SubMerchant?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("walletPurpose")
        public var walletPurpose: String?

        public init(
            iban: String? = nil,
            additionalData: [String: String]? = nil,
            billingAddress: Adyen.Payment.Address? = nil,
            card: Adyen.Payment.Card? = nil,
            selectedRecurringDetailReference: String? = nil,
            shopperEmail: String? = nil,
            shopperName: Adyen.Payment.Name? = nil,
            shopperReference: String? = nil,
            subMerchant: Adyen.Payment.SubMerchant? = nil,
            telephoneNumber: String? = nil,
            walletPurpose: String? = nil
        ) {
            self.iban = iban
            self.additionalData = additionalData
            self.billingAddress = billingAddress
            self.card = card
            self.selectedRecurringDetailReference = selectedRecurringDetailReference
            self.shopperEmail = shopperEmail
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.subMerchant = subMerchant
            self.telephoneNumber = telephoneNumber
            self.walletPurpose = walletPurpose
        }
    }
}
