import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubMerchantInfo: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Checkout.BillingAddress?
        public var amount: Adyen.Checkout.Amount?
        public var email: String?
        public var id: String?
        public var mcc: String?
        public var name: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("registeredSince")
        public var registeredSince: String?
        @Named("taxId")
        public var taxId: String?
        public var url: String?

        public init(
            address: Adyen.Checkout.BillingAddress? = nil,
            amount: Adyen.Checkout.Amount? = nil,
            email: String? = nil,
            id: String? = nil,
            mcc: String? = nil,
            name: String? = nil,
            phoneNumber: String? = nil,
            registeredSince: String? = nil,
            taxId: String? = nil,
            url: String? = nil
        ) {
            self.address = address
            self.amount = amount
            self.email = email
            self.id = id
            self.mcc = mcc
            self.name = name
            self.phoneNumber = phoneNumber
            self.registeredSince = registeredSince
            self.taxId = taxId
            self.url = url
        }
    }
}
