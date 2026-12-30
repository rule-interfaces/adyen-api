import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestActivationResponse: Hashable, Sendable, JSON.Coded {
        @Named("companyId")
        public var companyId: String?
        @Named("merchantId")
        public var merchantId: String?

        public init(companyId: String? = nil, merchantId: String? = nil) {
            self.companyId = companyId
            self.merchantId = merchantId
        }
    }
}
