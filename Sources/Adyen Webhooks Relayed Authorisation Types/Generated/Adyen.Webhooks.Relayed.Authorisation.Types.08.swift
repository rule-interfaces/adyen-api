import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantData: Hashable, Sendable, JSON.Coded {
        @Named("acquirerId")
        public var acquirerId: String?
        public var mcc: String?
        @Named("merchantId")
        public var merchantId: String?
        @Named("nameLocation")
        public var nameLocation: Adyen.Webhooks.Relayed.Authorisation.NameLocation?
        @Named("postalCode")
        public var postalCode: String?

        public init(acquirerId: String? = nil, mcc: String? = nil, merchantId: String? = nil, nameLocation: Adyen.Webhooks.Relayed.Authorisation.NameLocation? = nil, postalCode: String? = nil) {
            self.acquirerId = acquirerId
            self.mcc = mcc
            self.merchantId = merchantId
            self.nameLocation = nameLocation
            self.postalCode = postalCode
        }
    }
}
