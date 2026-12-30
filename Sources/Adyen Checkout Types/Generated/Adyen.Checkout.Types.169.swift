import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubMerchant: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var mcc: String?
        public var name: String?
        @Named("taxId")
        public var taxId: String?

        public init(city: String? = nil, country: String? = nil, mcc: String? = nil, name: String? = nil, taxId: String? = nil) {
            self.city = city
            self.country = country
            self.mcc = mcc
            self.name = name
            self.taxId = taxId
        }
    }
}
