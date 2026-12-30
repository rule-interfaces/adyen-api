import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayToResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("merchantName")
        public var merchantName: String?
        @Named("payToPurpose")
        public var payToPurpose: String?

        public init(merchantName: String? = nil, payToPurpose: String? = nil) {
            self.merchantName = merchantName
            self.payToPurpose = payToPurpose
        }
    }
}
