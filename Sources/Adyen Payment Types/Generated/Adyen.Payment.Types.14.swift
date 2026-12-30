import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundSource: Hashable, Sendable, JSON.Coded {
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("billingAddress")
        public var billingAddress: Adyen.Payment.Address?
        public var card: Adyen.Payment.Card?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperName")
        public var shopperName: Adyen.Payment.Name?
        @Named("telephoneNumber")
        public var telephoneNumber: String?

        public init(
            additionalData: [String: String]? = nil,
            billingAddress: Adyen.Payment.Address? = nil,
            card: Adyen.Payment.Card? = nil,
            shopperEmail: String? = nil,
            shopperName: Adyen.Payment.Name? = nil,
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
