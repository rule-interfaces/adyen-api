import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantAcquirerPair: Hashable, Sendable, JSON.Coded {
        @Named("acquirerId")
        public var acquirerId: String?
        @Named("merchantId")
        public var merchantId: String?

        public init(acquirerId: String? = nil, merchantId: String? = nil) {
            self.acquirerId = acquirerId
            self.merchantId = merchantId
        }
    }
}
