import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantData: Hashable, Sendable, JSON.Coded {
        public var mcc: String?
        @Named("merchantId")
        public var merchantId: String?
        @Named("nameLocation")
        public var nameLocation: Adyen.Webhooks.Accounting.NameLocation?
        @Named("postalCode")
        public var postalCode: String?

        public init(mcc: String? = nil, merchantId: String? = nil, nameLocation: Adyen.Webhooks.Accounting.NameLocation? = nil, postalCode: String? = nil) {
            self.mcc = mcc
            self.merchantId = merchantId
            self.nameLocation = nameLocation
            self.postalCode = postalCode
        }
    }
}
