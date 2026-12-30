import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationMerchantData: Hashable, Sendable, JSON.Coded {
        @Named("acquirerId")
        public var acquirerId: String?
        public var city: String?
        public var country: String?
        @Named("countryCode")
        public var countryCode: String?
        public var mcc: String?
        @Named("merchantId")
        public var merchantId: String?
        public var name: String?
        @Named("postalCode")
        public var postalCode: String?

        public init(
            acquirerId: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            mcc: String? = nil,
            merchantId: String? = nil,
            name: String? = nil,
            postalCode: String? = nil
        ) {
            self.acquirerId = acquirerId
            self.city = city
            self.country = country
            self.countryCode = countryCode
            self.mcc = mcc
            self.merchantId = merchantId
            self.name = name
            self.postalCode = postalCode
        }
    }
}
