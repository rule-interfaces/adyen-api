import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalBoardingData: Hashable, Sendable, JSON.Coded {
        @Named("companyId")
        public var companyId: String
        @Named("uniqueTerminalId")
        public var uniqueTerminalId: String
        @Named("merchantId")
        public var merchantId: String?
        @Named("storeId")
        public var storeId: String?

        public init(companyId: String, uniqueTerminalId: String, merchantId: String? = nil, storeId: String? = nil) {
            self.companyId = companyId
            self.uniqueTerminalId = uniqueTerminalId
            self.merchantId = merchantId
            self.storeId = storeId
        }
    }
}
