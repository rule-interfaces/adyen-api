import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlipayPlusInfo: Hashable, Sendable, JSON.Coded {
        @Named("branchName")
        public var branchName: String?
        @Named("merchantMobileAppName")
        public var merchantMobileAppName: String?
        @Named("productServiceDescription")
        public var productServiceDescription: String?
        @Named("settlementCurrencyCode")
        public var settlementCurrencyCode: String?

        public init(branchName: String? = nil, merchantMobileAppName: String? = nil, productServiceDescription: String? = nil, settlementCurrencyCode: String? = nil) {
            self.branchName = branchName
            self.merchantMobileAppName = merchantMobileAppName
            self.productServiceDescription = productServiceDescription
            self.settlementCurrencyCode = settlementCurrencyCode
        }
    }
}
