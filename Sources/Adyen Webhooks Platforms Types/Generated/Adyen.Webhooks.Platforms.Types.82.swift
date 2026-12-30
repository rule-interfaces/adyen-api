import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UltimateParentCompanyBusinessDetails: Hashable, Sendable, JSON.Coded {
        @Named("legalBusinessName")
        public var legalBusinessName: String?
        @Named("registrationNumber")
        public var registrationNumber: String?
        @Named("stockExchange")
        public var stockExchange: String?
        @Named("stockNumber")
        public var stockNumber: String?
        @Named("stockTicker")
        public var stockTicker: String?

        public init(legalBusinessName: String? = nil, registrationNumber: String? = nil, stockExchange: String? = nil, stockNumber: String? = nil, stockTicker: String? = nil) {
            self.legalBusinessName = legalBusinessName
            self.registrationNumber = registrationNumber
            self.stockExchange = stockExchange
            self.stockNumber = stockNumber
            self.stockTicker = stockTicker
        }
    }
}
