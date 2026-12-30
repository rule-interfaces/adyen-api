import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GooglePayResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("merchantId")
        public var merchantId: String?
        @Named("reuseMerchantId")
        public var reuseMerchantId: Bool?

        public init(merchantId: String? = nil, reuseMerchantId: Bool? = nil) {
            self.merchantId = merchantId
            self.reuseMerchantId = reuseMerchantId
        }
    }
}
