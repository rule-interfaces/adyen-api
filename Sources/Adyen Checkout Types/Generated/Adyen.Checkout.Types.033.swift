import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundOrigin: Hashable, Sendable, JSON.Coded {
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.Address?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.Name?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("walletIdentifier")
        public var walletIdentifier: String?

        public init(
            billingAddress: Adyen.Checkout.Address? = nil,
            shopperEmail: String? = nil,
            shopperName: Adyen.Checkout.Name? = nil,
            telephoneNumber: String? = nil,
            walletIdentifier: String? = nil
        ) {
            self.billingAddress = billingAddress
            self.shopperEmail = shopperEmail
            self.shopperName = shopperName
            self.telephoneNumber = telephoneNumber
            self.walletIdentifier = walletIdentifier
        }
    }
}
