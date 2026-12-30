import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundSource: Hashable, Sendable, JSON.Coded {
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("billingAddress")
        public var billingAddress: Adyen.Payout.Address?
        public var card: Adyen.Payout.Card?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperName")
        public var shopperName: Adyen.Payout.Name?
        @Named("telephoneNumber")
        public var telephoneNumber: String?

        public init(
            additionalData: [String: String]? = nil,
            billingAddress: Adyen.Payout.Address? = nil,
            card: Adyen.Payout.Card? = nil,
            shopperEmail: String? = nil,
            shopperName: Adyen.Payout.Name? = nil,
            telephoneNumber: String? = nil
        ) {
            self.additionalData = additionalData
            self.billingAddress = billingAddress
            self.card = card
            self.shopperEmail = shopperEmail
            self.shopperName = shopperName
            self.telephoneNumber = telephoneNumber
        }
    }
}
