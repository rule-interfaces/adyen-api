import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayToInfo: Hashable, Sendable, JSON.Coded {
        @Named("merchantName")
        public var merchantName: String
        @Named("payToPurpose")
        public var payToPurpose: String

        public init(merchantName: String, payToPurpose: String) {
            self.merchantName = merchantName
            self.payToPurpose = payToPurpose
        }
    }
}
